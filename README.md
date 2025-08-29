# String Calculator (TDD Kata)

This project is an implementation of the **String Calculator Kata** using **Test Driven Development (TDD)** in Dart.

The goal of this kata is to practice writing clean, incremental code by starting with the simplest solution and evolving it step by step, guided by tests.

---

##  Features Implemented

- `add(String numbers)` method that:
    - Returns `0` for an empty string
    - Returns the number itself if only one number is provided
    - Returns the sum of two numbers separated by commas
    - Handles an **unknown amount of numbers**
    - Supports **newline (`\n`) as a delimiter**
    - Supports **custom delimiters** defined like `//;\n1;2`
    - Throws an exception when negative numbers are passed, showing all negatives in the message
    - Ignores numbers **greater than 1000**
    - Supports **delimiters of any length**, e.g. `//[***]\n1***2***3`
    - Supports **multiple delimiters**, e.g. `//[*][%]\n1*2%3`
    - Supports **multiple delimiters with length > 1**, e.g. `//[***][%%]\n1***2%%3`

---

## Run the Project 
- Command - dart test

##  Project Structure

