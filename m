Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953965;
	b=kJlqIrH2kDlZth8cQ+ttWGoPVcgVeiQRaKQs2k34ElKV7xj93Oo9wlO0rpuOVYurVAnz
	 Lg4WmYRSeD1yS5LH45b5Tvg+nvsAU621mcQwVmGOBbkXlqA4VQwZxQUKTj48dWdc8uUeg
	 g1EpJqVuslQC990VvU6Ioi/jqxieMfDU2ag8ywzvcshaIyeAWffE9LgzIeg1N7oNufdFy
	 T5vBIyGWS6BiLNszLdQj2hN0c1dFSujc8O3uV0S7ag8OhbINAqJYLn1j+HPsvOL/CvTx9
	 mfxKzYiEE7d1Z9HMP6RclU4imUyVxG6wtC18AWzh2vHct1wWkNkfJkooiRhadbJhC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XKNsgY8gp7qUwhUi/kKwDo0JnWSOiuTSITdkZ9EuJQc=;
	b=Fh2xUW9b8ATu3UemAK39X5872RsOx6trJAKELD5l7QhF0cG2kP2Kt+qdNo6/hFvx7tWE
	 NJ/TYG4DdCiLJHjzfsTcWrOzsDuQ0ktxNlnsMDxY1dXnEMoQxHAi+Vzfj0JW42KGxYSSy
	 ygTbmFsCQAS5soYyjlPcCPfenx4oR6JCJD+2VCFz3h0ZlxMPGMM7gRaeOL6Rj1Z6IyUdX
	 xJs59LdeVkJNUl5ohzC0ZO0rAbWOGoizlswlPtTDSyxT/IEWyODNqLoJ5iO5q1YoUYHqH
	 J+J+UUNBTfkcVJjBlMnBpezJw2QW0fMXu/GlK3or8/rpTTGVERPd11hlPfwIYiFj2QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1RL9tNH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A179606A31D;
	Fri, 11 Dec 2026 01:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1RL9tNH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727871F0093B;
	Fri, 11 Dec 2026 01:52:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796953965;
	bh=XKNsgY8gp7qUwhUi/kKwDo0JnWSOiuTSITdkZ9EuJQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X1RL9tNHyjUdjQIlU3vnFgUJ7AASiq9q+CPO0Lh2khfwYeXvefp0NUA7od/PLdcXT
	 P7QuQ25l7QT7DGNMHctr7ptD7powFvpcbW2WbBRISYRKty0atbG/lVPAhbfkRTF2M2
	 zftbQ5L92BnAQwdpqvoc0WiGB6yclSNLAz6hqnW0QpJSfUauq/Fbw8gaU4mgHsf0Dl
	 GJphvpnllH8ZtpAf/pK9fMXRPv6Pgqdvr54CPFUbs9CD1RKCuCJ+d2eKnZprizWwie
	 qsBC+8dfaaaTbqeeGYQ5s0R4bsTfdjC6KawRt9mjCVCGn2J0mJHWWI5X+Unf0+kBJ+
	 Ez0kcEY0sWbwQ==
Message-ID: <sashiko-outbox-262324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/8] selftests/proc: Add KALLSYMS_QUERY_* ioctl tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Samuel Wu" <wusamuel@google.com>
Cc: bpf@vger.kernel.org, linux-modules@vger.kernel.org, "Petr Pavlu" <petr.pavlu@suse.com>
In-Reply-To: <20261211013215.2443888-18-wusamuel@google.com>
References: <20261211013215.2443888-10-wusamuel@google.com>
 <20261211013215.2443888-18-wusamuel@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 01:52:42 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] selftests/proc: main() and scan_text() bypass kselftest
  reporting wrappers
- [Low] selftests/proc: main() silently skips module test without skip
  reason
- [Low] selftests/proc: scan_text() may pick unresolvable livepatch
  module symbols
- [Low] selftests/proc: scan_text() can select freed init or L0* module
  symbols
- [Low] selftests/proc: scan_text() omits L0* prefix from plain_name
  filter
--

commit a5133d130c43516dec4925df67631ed0471e3061
Author: Samuel Wu <wusamuel@google.com>

selftests/proc: Add KALLSYMS_QUERY_* ioctl tests

This commit adds the proc-kallsyms-query selftest to exercise the
KALLSYMS_QUERY_BY_NAME and KALLSYMS_QUERY_BY_ADDR ioctls against
/proc/kallsyms, and hooks it into tools/testing/selftests/proc/Makefile
and .gitignore.

> diff --git a/tools/testing/selftests/proc/proc-kallsyms-query.c b/tools/t=
esting/selftests/proc/proc-kallsyms-query.c
> new file mode 100644
> index 0000000000000..10c75a8ec457e
> --- /dev/null
> +++ b/tools/testing/selftests/proc/proc-kallsyms-query.c
> @@ -0,0 +1,248 @@

[ ... ]

> +		module =3D n =3D=3D 4 && strcmp(mod, "bpf") &&
> +			 strncmp(mod, "__builtin__", strlen("__builtin__"));

[Severity: Low]
Can this match a freed module __init function retained by ftrace?

When an active ftrace tracer retains freed init symbols,
ftrace_mod_get_kallsym() emits them in /proc/kallsyms with type 'T' and the
module's real name rather than "__builtin__ftrace".

If no loaded module has core text symbols (such as an init-only module),
scan_text() picks that symbol for ref.mod_addr.  KALLSYMS_QUERY_BY_ADDR
resolves it via ftrace_mod_address_lookup(), while KALLSYMS_QUERY_BY_NAME
with query_module only searches KSYM_SEC_MODULE and fails with -ENOENT.

> +		text =3D type =3D=3D 't' || type =3D=3D 'T';
> +		plain_name =3D name[0] !=3D '.' && name[0] !=3D '$';

[Severity: Low]
Should plain_name also exclude the "L0" prefix from
is_ignored_kernel_symbol()?

For a livepatch module (where is_core_symbol() keeps the full symtab) or a
module in MODULE_STATE_COMING, /proc/kallsyms can emit local "L0" text
labels such as those generated on LoongArch.

find_kallsyms_symbol() skips is_ignored_kernel_symbol() entries during
KALLSYMS_QUERY_BY_ADDR, so selecting one as ref.mod_addr causes by_addr() to
fail the exact address assertion.

[ ... ]

> +		} else if (module && text && plain_name && !ref.mod_addr) {
> +			ref.mod_addr =3D addr;
> +			strcpy(ref.mod, mod);
> +		}

[Severity: Low]
Can picking the first matching module text symbol fail when a livepatch
module is loaded?

is_core_symbol() returns true unconditionally for livepatch modules, keeping
their .init.text symbols (such as livepatch_mod_init) in core_kallsyms even
after do_init_module() removes init memory from mod_tree and frees it.

Because newly loaded modules are prepended to the modules list, scan_text()
can pick that freed init address for ref.mod_addr, which
KALLSYMS_QUERY_BY_ADDR cannot resolve via __module_address().

[ ... ]

> +	/* Module symbol: BY_ADDR and BY_NAME with query_module agree */
> +	if (ref.mod_addr) {

[Severity: Low]
Should this report an explicit skip with a reason string when ref.mod_addr
is 0?

On a kernel built with CONFIG_MODULES=3Dn or with no loaded modules exposing
text symbols, the module symbol test is silently omitted instead of
reporting why it was skipped.

[ ... ]

> +	close(fd);
> +	return 0;
> +}

[Severity: Low]
Should this test report results through the kselftest.h or
kselftest_harness.h wrappers instead of raw assert() and a bare return 0?

The test includes kselftest.h only for ksft_exit_skip() (without calling
ksft_print_header()), aborts on setup failures like fopen() in scan_text()
with assert() instead of ksft_test_result_error(), and emits no KTAP header,
plan, or pass/fail results on normal runs.

Splitting the cases into FIXTURE()/TEST_F() with ASSERT_*/EXPECT_* (or
ksft_test_result_*() with ksft_finished()) would match the kselftest
conventions used by recent proc selftests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211013215.2443=
888-10-wusamuel@google.com?part=3D8
