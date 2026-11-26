/**
 * @file Tree-sitter grammar for Ethos files, read as ethos-zero reads them:
 * a protos structure whose meaning comes from position.
 * @license MIT
 */
/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

const opaqueGlyph = /[^()\\]|\\./;
const parenthesized = (inner) => seq("(", repeat(inner ? choice(opaqueGlyph, inner) : opaqueGlyph), ")");

module.exports = grammar({
  name: "ethos",

  extras: $ => [
    /[\s﻿⁠​]/,
    $.comment,
  ],

  rules: {
    source_file: $ => repeat($._node),

    _node: $ => choice(
      $.headed,
      $.applied,
      $.rooted,
      $.braced,
      $.bracketed,
      $.white_bracketed,
      $.angled,
      $.string,
      $.meaning,
      $.symbol,
    ),

    headed: $ => seq(
      field("head", $.symbol),
      optional(field("constraints", $.constraints)),
      field("separator", $.separator),
      field("body", $._node),
    ),
    applied: $ => seq(
      field("head", $.symbol),
      field("constraints", $.constraints),
    ),
    rooted: $ => seq(":", field("reference", choice($.headed, $.applied, $.symbol))),
    constraints: $ => seq(token.immediate("<"), repeat($._node), ">"),
    separator: $ => choice(token.immediate("."), token.immediate("!"), token.immediate(":")),

    braced: $ => seq("{", repeat($._node), "}"),
    bracketed: $ => seq("[", repeat($._node), "]"),
    white_bracketed: $ => seq("⟦", repeat($._node), "⟧"),
    angled: $ => seq("<", repeat($._node), ">"),

    string: $ => token(seq("«", repeat(choice(/[^\\»]/, /\\./)), "»")),
    meaning: $ => token(parenthesized(parenthesized(parenthesized()))),

    symbol: $ => /[^\s{}⟦⟧\[\]<>«»();.!:]+/,
    comment: $ => token(seq(";", /[^\n]*/)),
  },
});
