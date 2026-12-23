Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798060014;
	b=ASWBbiRCyYkunNnQ5bOlAKaMHs7yEwJJOY1eexEwgftt5tfV4fqeC5UB2o7zMj2JmIhz
	 T01gBpJpsavZfEbzSAa7OmPqd5Jg+wyd9WJbPWpx4LbYnW3IjKueivHMwTZmiP0tNNZHM
	 McEpK0NTqv/sNScIaWPodMGdf/4xCtRLPhF7Yv+GMa+2GvAL/FjcIBHFZYEzP/nHY8fuG
	 S0zHj4TMRf3Mz4J53TTugtQyWLzEbqai/N5VOwhebpup4BmOqpqHWqr9lusOwvTUIfEPe
	 fnz/eFxddF/40a+2fyA9u0Tir3nHduLRGyBQHnz4285th/GKwzfrNd06vO2p+Mc55Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
	b=0j3a+oh5StqXDsyHlwMxyiEBAKwRJ06gJ3E078ZFGU+5k/YbL4E0rHpLzsY4uI6qO3B7
	 8SJS3iAp3TqWepewcFVlIeEyQ8Cujo+6TSF3yp9u5uXkEy+ASvpLnaqcui1cUmOS4cApk
	 bA8G/JV+aCvhF4vrliifKo3mQKWo3lVUa/CRf+StIpdajZ8/+DhJ3O//3wXfBfZDhdabK
	 aKfJjUcNiipX1IoG+nA7lTEQk4VLNII3+OAquX+rJMmowvnOdSlMY3KAYTGf9T3Q2Fiuo
	 JGKe8O8kyLxDSG1f0kt8j71zxDyfE+XtGaYGNqwWnOfNlE5ubPzRpNSv1u9/m3UWQ0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG;
	arc=fail smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF35606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 21:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4016002eec.0
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 13:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798060013; cv=none;
        d=google.com; s=arc-20260327;
        b=oyXgvJTrnplLrOavjavJl0rpaSANSlO2ehA8gB/aSbg5zI7/Q3apVwuv0fJj+V5tFG
         xbh8ETGQvEThWSd3aKvrkvHCkysuMOpgsXzawH2ey78cLpGWfQghJJa2jx4+0i5ct7yd
         HTuW1vivNm5BRtIVgAoFdLu0ioKOKWFY5oboffRqThndQArzRDzv6qPdxoptXS+QfwcL
         hVZOka7/YSBj5iYOICI6qrdm0XDmHEKP8uFRHuNnClj8+qk1Gtw+zEIJvw3pJwbBIGTE
         gmy1ed5WCWzt32K01Fa+B5eLGO5yDxuppTQh1gVZ8SdlD8y7dEoJ3iBQpJiW6kd/6Id8
         rOOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        fh=IR1rDuToAAiAtWInYJmPOm/ow6RtsL0Gcrm4PmYOBfo=;
        b=X4jk7k3uCn+vdYshyg2H7JDGra4+UXloTZ5C6UvP5zZmnDTBDNeWZLqTdUpJiFEsoy
         NfBG8CcGpSgKRU9IJOhAzxuSIIhqfn9JD0EJeunLbmIFS0lQz3Uzvflwu8VuDuIBwDm7
         4buDJ8udo9IJa3S2SAtJJ/cbp21gFApe2JDoNn/HKxbaIv4mlQXG/O8DQmzzqdI2AOT3
         qmX9RQQiMmQWA+VqeeTbWDX47qVjc5OlF1LOqH9HWLpirS0iV1/LnkJvvtB9z8rDoQ1f
         870SoXKgFDdVo7jkHTAUfBEVVASq2nSFJSrqaDl8FshIvK7IG4sXaM6xOCp+64FPCowX
         UMRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060013; x=1798664813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=EEADukVGIs/BiLIqe6JhxFQO0yqL8yvkzGRkSxUwmMI5Lf/E2r2jDx7KwZTlrnXZ83
         IeoiRSmxvh58LcEM44BipS/kOt8o79zn06gj/+U4XDUNSBmwJq8u9rXtWPliEYXPU08T
         6uKuD7FTe6EBCnclTsOZWellxoISWKECE+Nys58181tiSOV0MP3X4T5WYr4vzEZU2g58
         gMDBcsB65qKffJ1IcVkRZs6lS5Ups+WrMjoGAjBuB+4QbZohnASeUI+Ho64xK4q9y/fu
         3/0kJCEQ4vGvn7wTsER8gT4RUNNY5dVFJl54U/DD51fQII31ADLmNgbCaeRcjMIWMldD
         2F6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060013; x=1798664813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=DhYPogIe1cfKOyfZZ0Hi1EeLyKt2tg4RGIBgnHHSOJc/+yeUSpOQBSyXcxFU7wTO0E
         bL+3u5EDZLI0jhtuySpDTo9y4lAO4Gkc8z6iTHwtRl2exN4hiCS056GxFfPF8RCR/aKl
         yteY6svniyLAsOhMqJECLg7QzwHaaIQiWpctGCmID4cKJyio89lWh/4fFb+iTM7owmUH
         onrT2EvPmlNT6cbUG17lS7FK2Wgmfm0gNDql9+swd93oqpL01vS9uJnX3LPaemEo1q4W
         TbNrxMr5JoBQ4Gr6tRt+THJPfbstsDZokzbOPmfVDdbgalZPrYGh4aiodalBB0MpJXqP
         subQ==
X-Gm-Message-State: AB4q+uF+HZ6bhxeIwgE51lcYL6VJ5KrnJmcEiU0xfcueO4id1Rx6Dgcm
	Ry7VRqnCCQciW1g0ZBbSVEKuU+UbKdigIHQ/QkCTQlhKa28vzhH7gcW5EiCjivmOH/hvXBb/Yvm
	MkDJIX8qKUUaflgimL0c87B6Wq9tctJg=
X-Gm-Gg: AZFdTZcLAgCeieZc8ZMiaLEzdQ2d1BE68XXfHuIetEbK0tH3b8YgojfpZBLKnw+vM0A
	s2LL6z1Qrunk9ToYdYhaX++3a8XQBxaTtC/Lxi0dcmkCwyMtNmAU5zmGW6DPaK8Dt7IOgDPe579
	tnJAWxMaGkpJXOTlvc3C5DRIROteHpqXDxmQGc8B1tOx6zJMldIIYR5Fl/+mEudeytJK5unD+9M
	zUQb6ULQKMTI+cHpUpJJkcHDaSPwqNPugBb/eNStrOvfdiZ9sU8Iojq88ygOrpjCYOfT+xIUUNR
	LeE7l9duc8GQlmbwdS22IMerHLWJN4ss8e96YjF+ezKqNKw2wNyy3pvjIqYYbiwipwgaiYMambU
	CGs2WDBUbOkLnyQQSS4INnYRopUYolB09wVpo3rww+x64tJH9H+E9bXL7UAW+0ZnCmBMqOivMju
	B3WV+mdJAhMdLszhwqAiPY4Pt8xYle7oDQ9+Z5cPca4mF3Fp4=
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id
 a92af1059eb24-1c9b40ec12fmr5876314c88.4.1798060012858; Wed, 23 Dec 2026
 13:06:52 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222173018.679096-1-yehoshuapw@gmail.com> <20261222173018.679096-3-yehoshuapw@gmail.com>
 <sashiko-outbox-284744@kernel.org>
In-Reply-To: <sashiko-outbox-284744@kernel.org>
From: =?UTF-8?B?15nXlNeV16nXoiDXldec15o=?= <yehoshuapw@gmail.com>
Date: Wed, 23 Dec 2026 23:06:39 +0200
X-Gm-Features: Aa3M54o37uBI_aEnKStDu4StjxPyMq6TQHHAdJJ6gCPSlXRHIdsaYRgR2Y36_S4
Message-ID: <CAMcanRVjbxQrQ_sfpemUu6ropSvOGHBE9MRT=7Mj+ox7epocUQ@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, 
	naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function

DENYLIST does not work here: it only applies with -d, so manual runs
could still fail. From reading the code, the redirect subtest would not
pass on arm64, loongarch, riscv or s390. Leaving the guard.

> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()

v2: added a reason when the fail_function inject file is not writable.

> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall

v2: fail-nth is opened in advance, with no other system call between the
write and nanosleep.

> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()

v2: added a reset right after the call.

Also in v2: fixed a crash in patch 1, which is why BPF CI failed. Since
commit 71531b583c94 the size pass has no image, so two stores in v1 went
to an address near 0.

On Tue, Dec 22, 2026 at 7:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function
> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()
> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall
> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()
> --
>
> commit a75fbc2643cf08409cb16eb3a5fb4528022f9a53
> Author: Yehoshua P Wallach <yehoshuapw@gmail.com>
>
> selftests/bpf: Test fexit together with fail_function
>
> This commit adds a serial BPF selftest exercising an fexit trampoline
> attached to nanosleep together with fail_function in both the resume and
> error-injection redirect paths.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function=
.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > new file mode 100644
> > index 0000000000000..84601cf4b51ad
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > @@ -0,0 +1,59 @@
>
> [ ... ]
>
> > +     if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
> > +             goto disarm;
> > +
> > +     /* EFAULT, unless the call is redirected */
> > +     errno =3D 0;
> > +     syscall(__NR_nanosleep, NULL, NULL);
> > +     if (inject)
> > +             ASSERT_NEQ(errno, EFAULT, "redirected");
>
> [Severity: Low]
> Can write_sysctl() consume current->fail_nth before syscall(__NR_nanoslee=
p)
> runs?
>
> After write() sets current->fail_nth to 1, write_sysctl() still executes
> close(fd) and ASSERT_EQ().  In verbose mode (test_progs -v), stdout is no=
t
> redirected to open_memstream() for serial tests, so ASSERT_EQ() flushes v=
ia
> a write(1, ...) syscall.
>
> With CONFIG_FAULT_INJECTION_USERCOPY=3Dy, copy_from_user() during that wr=
ite
> calls should_fail_usercopy() -> should_fail_ex(), which decrements
> current->fail_nth to 0 before checking attr->probability =3D=3D 0.  The
> subsequent nanosleep then returns EFAULT and fails the redirect assertion=
.
>
> Writing directly to an already-open fail-nth descriptor without intermedi=
ate
> stdio or syscalls, or using fail_function's own probability/times/task-fi=
lter
> attributes with /proc/thread-self/make-it-fail, would avoid consuming
> fail-nth early.
>
> [ ... ]
>
> > +disarm:
> > +     write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
> > +out:
> > +     fexit_sleep_lskel__destroy(skel);
> > +}
>
> [Severity: Low]
> Should teardown reset /proc/thread-self/fail-nth back to 0 when inject is
> true?
>
> If nanosleep does not consume current->fail_nth (for example when
> kprobes_all_disarmed is set and fei_kprobe_handler() never runs), fail_nt=
h
> stays armed at 1.  That can fail the disarm write_sysctl() and leave the
> kprobe registered globally, or leak into later serial tests on this threa=
d.
>
> > +
> > +void serial_test_fexit_fail_function(void)
> > +{
> > +#ifndef __x86_64__
> > +     test__skip();
> > +     return;
> > +#endif
>
> [Severity: Low]
> Why gate this on #ifndef __x86_64__ instead of using
> tools/testing/selftests/bpf/DENYLIST.<arch>?
>
> Per tools/testing/selftests/bpf/README.rst, per-architecture exclusions u=
se
> DENYLIST.<arch>.  The test is architecture-neutral (arm64 and s390x also
> support BPF_TRAMP_F_ORIG_STACK, and kernels without CONFIG_FAIL_FUNCTION
> already skip via access()), so hardcoding __x86_64__ blocks other arches.
>
> > +     if (access(FAIL_FUNC_INJECT, W_OK)) {
> > +             test__skip();
> > +             return;
> > +     }
>
> [Severity: Low]
> Should both test__skip() paths in serial_test_fexit_fail_function() log w=
hy
> the test was skipped?
>
> test__skip() only updates the skip counter without printing any message, =
so
> kselftest logs cannot tell whether the test skipped due to the architectu=
re
> guard, missing CONFIG_FAIL_FUNCTION, unmounted debugfs, or permissions.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222173018.67=
9096-1-yehoshuapw@gmail.com?part=3D2
