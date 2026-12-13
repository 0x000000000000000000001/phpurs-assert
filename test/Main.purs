module Test.Main where

import Prelude

import Effect (Effect)
import Effect.Console (log)
import Effect.Exception (try)
import Effect.Exception.Unsafe (unsafeThrow)
import Test.Assert
  ( assert
  , assert'
  , assertEqual
  , assertEqual'
  , assertFalse
  , assertFalse'
  , assertThrows
  , assertThrows'
  , assertTrue
  , assertTrue'
  )

main :: Effect Unit
main = do
  log "Test.Assert: passing assertions"
  assert true
  assert' "custom message" true
  assertTrue true
  assertTrue' "must be true" true
  assertFalse false
  assertFalse' "must be false" false
  assertEqual { expected: 42, actual: 40 + 2 }
  assertEqual { expected: "hello", actual: "hel" <> "lo" }
  assertEqual { expected: [ 1, 2, 3 ], actual: [ 1, 2, 3 ] }
  assertEqual' "record equality" { expected: { a: 1, b: true }, actual: { a: 1, b: true } }

  log "Test.Assert: assertThrows"
  assertThrows \_ -> (unsafeThrow "boom" :: Int)
  assertThrows' "expected boom" \_ -> (unsafeThrow "boom" :: String)

  log "Test.Assert: failing assertions throw catchable exceptions"
  r1 <- try (assert false)
  assert' "assert false must throw" (show r1 /= "(Right unit)")

  r2 <- try (assert' "custom failure" false)
  assert' "assert' false must throw" (show r2 /= "(Right unit)")

  r3 <- try (assertTrue false)
  assert' "assertTrue false must throw" (show r3 /= "(Right unit)")

  r4 <- try (assertFalse true)
  assert' "assertFalse true must throw" (show r4 /= "(Right unit)")

  r5 <- try (assertEqual { expected: 1, actual: 2 })
  assert' "assertEqual mismatch must throw" (show r5 /= "(Right unit)")

  r6 <- try (assertThrows \_ -> 123)
  assert' "assertThrows on non-throwing thunk must throw" (show r6 /= "(Right unit)")

  log "All Test.Assert tests passed."
