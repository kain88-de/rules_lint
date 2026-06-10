bats_load_library "bats-support"
bats_load_library "bats-assert"

@test "should report violations in bad.ps1" {
	bazel build --config=lint --output_groups=rules_lint_human //src:scripts
	local out
	out="$(bazel info bazel-bin 2>/dev/null)/src/scripts.AspectRulesLintPSScriptAnalyzer.out"
	run cat "$out"
	assert_output --partial "bad.ps1"
}

@test "fix mode produces a non-empty patch for whitespace violations" {
	run bazel build \
		--config=lint \
		--@aspect_rules_lint//lint:fix \
		--output_groups=rules_lint_patch \
		//src:fixable
	assert_success

	local patch_dir
	patch_dir="$(bazel info bazel-bin 2>/dev/null)/src"
	local nonempty
	nonempty="$(find "$patch_dir" -name "fixable.*.patch" -size +0c 2>/dev/null | head -1)"
	assert [ -n "$nonempty" ]
}
