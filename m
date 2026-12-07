Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665459;
	b=U44YGMe/J1QfPkZNamHuRzT7GpPsZjv/DYvG+KxIAISFn+KnLK6dz+Byjxl8EWXsHFgs
	 aXgILxfB90YYGj6KCJVwPfBgSRlrny0kDLEoXRN9mZY5XdAYSTVxU+lnAL7WnuxUfzyVs
	 fYumHap1RLDCDp4tkUNLSjvs6LqcNKv4ooXIPvZpCdcs0GEpMgVYoKpuw3Us46+TNZ8WY
	 O5zI0Cpq3NwofsQVDcd2TvdxbRGiekPCLFAf4VcMlRcoO8tsDivEoFCdJ2MAXzvM8a/0i
	 7A95v7K0pqwc7eHq73O8gwj4VNu1+noRy+v5c9WqtMUcLBraG44YGdASDez8Ao4WXCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665459;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CsauVthR9kUdYcTy2WCvQHjM78ldVN1/upkJhy5vhp4=;
	b=k3TiP7+ctez5BcKsCTAwF/EahjB7YmSygpZ+51jJtB6WflEM9kS37hSPRnHIs6Jk/Lje
	 XQ9UAWL39slwXIuwECW7fKmqk9EEZB4e44HFWnUic95OFKZi8vsecuqpaBdYaTPijjnwY
	 HwmSJkm3MJN5sxrKtbXCNDrgrJiSzk1a7DSVpX+jQEu6idPJe2rUxPOj5HTOMRL6L0nEH
	 ttVVxBeNitMA6+O5JJ8gJNtJYfeKkSzfslOI4u6KcjBXtE8R0aq8oE3dQMgkOmD4PJaD/
	 ERFf70VXB7m1jOOoX4OvgNuKRSyrE9pGUg4GU+KQjAEzcLGUTgg6sBn2NRhNsXn0WMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="N6yFsmX/";
	arc=none smtp.remote-ip=91.218.175.29
Received: from mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD411606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 17:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD411606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=N6yFsmX/
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/ziqXJa8tgbpykKZFYdeeeg/BVZi4/N0fcsBuld2aqk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796665455; v=1; x=1797270255;
 b=N6yFsmX/KL1P5tBp93KjPeXNKX1OcKIMNCwzKcoPyGOc1naDc+AVZ9RzB8BhCPnQwtFW6xbp
 8XkxhD3YOB/WgUNgTwgF1LwR5R+W60oQ38YDGc4zc/MgU+Hp9BE/skPN+6aTg2fzoIN5LosCV4n
 qm9n2L7vMHxNKi9C281m7CiI=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 28193946c7c8c1da;
	Mon, 07 Dec 2026 17:44:15 +0000
X-Mizu-Trace-ID: 28193946c7c8c1da
X-Migadu-Flow: FLOW_OUT
Message-ID: <a8861239-7cde-4449-acc5-fde8457844da@linux.dev>
Date: Mon, 7 Dec 2026 09:44:12 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/3] libbpf: Poison an ALU relocation whose
 value does not fit in the imm
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Eduard Zingerman
 <eddyz87@gmail.com>, kernel-team@fb.com
References: <20261206183026.35420-1-yonghong.song@linux.dev>
 <DNE93P8NFYUJ.4QNZ327VGKJB@gmail.com>
Content-Language: en-GB
From: Yonghong Song <yonghong.song@linux.dev>
In-Reply-To: <DNE93P8NFYUJ.4QNZ327VGKJB@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/6/26 9:28 PM, Alexei Starovoitov wrote:
> On Sun, Dec 06, 2026 at 10:30 AM Yonghong Song <yonghong.song@linux.dev> wrote:
>> Patch 2 tests relocations whose target values fit in the imm, also from
>> 8-byte target enums and with negative values. Patch 3 tests target
>> values that do not fit, which make the load fail.
>>
>>    [1] https://github.com/llvm/llvm-project/pull/232498
>>    [2] https://github.com/llvm/llvm-project/pull/246702
> selftests are growing too fast. It's 254 lines for a 19 line patch.
> No released clang has [2], so I think CI will skip all 8 cases.
> In test_progs none of them needs the 'insn->imm < 0' part of
> insn_imm_fits().
> test_progs-no_alu32 uses -mcpu=v2. If clang emits ld_imm64 there,
> ___err_uint loads and the test fails.

You are right. The actual tests need llvm24. For llvm23 and below,
ld_imm64 is used and the test does not match patch 1.

>
> can we use core_reloc_raw.c instead ?
> It relocates raw insns against vmlinux BTF, so any compiler works.
> Values above 32 bits are not covered. The kernel doesn't match
> an enum with an enum64.

Make sense to use raw insns so we can do proper testing.

>
> No need to change insn_imm_fits() because of sashiko.
> BTF before v6.0 doesn't say whether 0xffffffff is -1.
> The local value decides. When it's 0, a target of -1 is poisoned there.
> Pls add that to the log of patch 1.

Will add.

>
> Instead of patches 2 and 3. I didn't try to build test_progs with it:
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> index 51f42b0..aad90e9 100644
> --- a/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> +++ b/tools/testing/selftests/bpf/prog_tests/core_reloc_raw.c
> @@ -309,9 +309,52 @@ out:
>   	close(btf_fd);
>   }
>   
> +/*
> + * Relocate the imm of a mov to an enumerator of vmlinux.
> + * DCACHE_PRIVATE is 0x80000000, PERF_EVENT_STATE_OFF is -1.
> + */
> +static void test_enumval_imm(void)
> +{
> +	struct {
> +		struct bpf_insn mov;
> +		const char *type, *name;
> +		bool fits;
> +	} tests[] = {
> +		{ BPF_MOV32_IMM(BPF_REG_0, 1), "dentry_flags", "DCACHE_PRIVATE", true },
> +		{ BPF_MOV64_IMM(BPF_REG_0, 1), "dentry_flags", "DCACHE_PRIVATE", false },
> +		{ BPF_MOV32_IMM(BPF_REG_0, 1), "perf_event_state", "PERF_EVENT_STATE_OFF", false },
> +		{ BPF_MOV64_IMM(BPF_REG_0, 1), "perf_event_state", "PERF_EVENT_STATE_OFF", true },
> +		/* bit 31 of the local value is set: both forms fit */
> +		{ BPF_MOV64_IMM(BPF_REG_0, -1), "dentry_flags", "DCACHE_PRIVATE", true },
> +		{ BPF_MOV32_IMM(BPF_REG_0, -1), "perf_event_state", "PERF_EVENT_STATE_OFF", true },
> +	};
> +	int i, enum_id, str_off, prog_fd;
> +	struct btf *btf;
> +
> +	for (i = 0; i < ARRAY_SIZE(tests); i++) {
> +		struct bpf_insn insns[] = { tests[i].mov, BPF_EXIT_INSN() };
> +
> +		btf = btf__new_empty();
> +		if (!ASSERT_OK_PTR(btf, "btf_new"))
> +			return;
> +		enum_id = btf__add_enum(btf, tests[i].type, 4);
> +		btf__add_enum_value(btf, tests[i].name, tests[i].mov.imm);
> +		str_off = btf__add_str(btf, "0");
> +		ASSERT_OK(btf__load_into_kernel(btf), "btf_load");
> +		prog_fd = load_core_relo_insns(btf__fd(btf), insns, ARRAY_SIZE(insns), NULL, 0,
> +					       enum_id, str_off, 0, true);
> +		ASSERT_HAS_SUBSTR(log, tests[i].fits ? "patched insn #0" : "value out of range",
> +				  tests[i].name);
> +		close(prog_fd);
> +		btf__free(btf);
> +	}
> +}
> +
>   void test_core_reloc_raw(void)
>   {
>   	test_early_core_relo();
> +	if (test__start_subtest("enumval_imm"))
> +		test_enumval_imm();
>   	if (test__start_subtest("bad_local_id"))
>   		test_bad_local_id();
>   }

Sounds good. Thanks!

>
> pw-bot: cr

