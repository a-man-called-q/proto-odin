package greeting

import "core:testing"

@(test)
greeting_message :: proc(t: ^testing.T) {
	testing.expect(t, len(MESSAGE) > 0)
}
