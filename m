Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206996;
	b=TrO+DuBR81wjlbY4KZbN89Mmo2oM+AypDi5bDBthk1L1ITfmgknS9d8d07W73QevixF9
	 58ZG5uNRd96Ay/J0dN+hDGkjn2qKePKDvqAUFNpnyzMceuUvvnVKe4XW24rGu7s7WksYq
	 SpeuwxReZ4wBhRg6aL++B6RpcvR9EuFPlkOIWGUBBUeomdKcec2Bf6pNBtZxe+KuP2fJR
	 ze7vqsmcjUz9Gli/RXQ1jDxFuXUn3+eeUJbggVc2eEIEMoA9W7uz/w1nf96h3erPdR+a5
	 TFSyZJxNPJiouVVHS6F3ihnpPdfsiGYEHB+B4mUEk9XhZl0rRBUTd8UTLxJVlLH39rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206996;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=xtFBEK5uysu/DV24mqgNdBaqJkwLCjDVFKwcce3rFHs=;
	b=KoZ81+4Iu2j8iX2mMFx0vT+kP4+00AYviozj49xTm+yL+oZ4uJpjIATmHb3Lbjh0jP66
	 EdzuNTqs4AKr2ARRPres7DjgA5R0PrA91xrR6qN8BlgAAIf3o0e2Cqmgd9d1HGq+EgQsh
	 9VG16o1FpuuqnNwl+aVq8Tqd405BWVJ7pkdLky/trBEij67hDSqfGjnPnh2UJS7VH0Kpv
	 u63AR+8vKsWy46qp9pPv+pc7vLyGQmL7Gt28hAhIAt0EocRpmuIqhs3l6tIL2/Q/Btud/
	 oQdaqCfR5LcUy7ibt4glIl1iJeaZl5ybyQozMDP8SZci1/l/vIUGwKk/cUssnGII/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkKyJT3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3FF606A31A
	for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 13:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SkKyJT3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C825C1F000DA;
	Fri, 25 Dec 2026 13:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206995;
	bh=xtFBEK5uysu/DV24mqgNdBaqJkwLCjDVFKwcce3rFHs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=SkKyJT3S4lq8fKovhlXjtkdohUxB5adcpabDSt+XRVw33znlno5tlG0MWMFul0hZo
	 uiW2gehN17PbwgWIkQG5sxtt1VCdUquqEqJz3tlWEXVzpb6SqyTRXlnmAjWSOgpnAs
	 cxbOHqY/3EdcZWDjRZR7toKFAqOK0Nf0eiEg+Ja/4djBbM3ln+V3ii4+Ao9UdOnffZ
	 op4tn/t5afXGdpM108mY8fSCxqg4vucHIFabQk5KOKpvrLDB3SFTeKedNN2DLscOgD
	 PMy3Ge2aVSGxCsvT0KatF7Nd1CFfEz4Q7GQenHpkYNPmKuoPt1n5oJZqKtvVbpW8h3
	 IastUeUCDWXlw==
Content-Type: multipart/mixed; boundary="===============6877748069094186359=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a6baf47fc90a8aa40e05ec80aa82a16920b8d3e29b2998c1dd2dc3759802961b@mail.kernel.org>
In-Reply-To: <20261225130949.55536-15-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-15-sebastian@sebastiandrazsky.com>
Subject: Re: [PATCH bpf-next 14/15] selftests/bpf: Test sizes and loops that depend on the packet length
From: bot+bpf-ci@kernel.org
To: sebastian@sebastiandrazsky.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sebastian@sebastiandrazsky.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 25 Dec 2026 13:56:33 +0000 (UTC)

--===============6877748069094186359==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test sizes and loops that depend on the packet length

TL;DR:
- Test issue: before_packet_bad may be refused by the offset-range check, so
  it might not catch a missing jump-counting rule
- Nit: AT_INDEX comment mentions a signed load that no user in the file has

> diff --git a/tools/testing/selftests/bpf/progs/verifier_pkt_len.c b/tools/testing/selftests/bpf/progs/verifier_pkt_len.c
> new file mode 100644
> index 000000000000..db4b95eb8af7
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/verifier_pkt_len.c

[ ... ]

> +/* A pointer before the packet can wrap too, so "not before the end" says nothing */
> +PKT_TEST(before_packet_bad, BAD_PKT,
> +	"r2 = r6; r2 += -3; r2 += r8; if r2 > r7 goto 1f; goto 9f;"
> +"1:"	"r3 = r6; r4 = 1;")

Is this test refused only because of the [0, MAX_PKT_PTR_OFF] check on the
destination offset in bpf_equations_jump()?

If that jump were wrongly counted, refine_diff() would only add
(r8 - 3) - len > 0, which is an upper bound on pkt_len.  len == 0 would
remain possible, and the 1-byte access in bpf_csum_diff(0, 0, data, 1, 0)
needs len >= 1, so it would still be refused with "invalid access to
packet".

That means the test would pass with or without the rule it is named for.

Would a variant that only the uncounted jump could prove catch a missing
rule?  For example, the fall-through of "if r2 > r7" followed by
"if r8 < 4 goto 9f" gives len >= r8 - 3 >= 1 if the jump were wrongly
counted.

[ ... ]

> +/* The load overwrites its own address. A store, a wide load and a load with a sign. */
> +#define AT_INDEX(insn)							\
> +	"r2 = r6; r2 += r8; if r2 > r7 goto 9f;"			\
> +	"r3 = r9; r3 += 2; if r3 > r8 goto 9f; r6 += r9;" insn
> +
> +PKT_LOAD(wide_load, __success, AT_INDEX("r6 = *(u16 *)(r6 + 0);"))
> +PKT_LOAD(wide_load_bad, BAD_PKT, AT_INDEX("r6 = *(u32 *)(r6 + 0);"))
> +PKT_LOAD(store, __success, AT_INDEX("*(u16 *)(r6 + 0) = r8;"))
> +PKT_LOAD(store_bad, BAD_PKT, AT_INDEX("*(u16 *)(r6 + 1) = r8;"))

this isn't a bug, but the comment above AT_INDEX mentions "a load with a
sign", and none of the AT_INDEX users in this file is a signed load
(wide_load, wide_load_bad, store, store_bad and store_imm_bad are all
u16/u32 accesses).  The signed variant lives in verifier_pkt_args.c.  Should
that last item be dropped from the comment?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51792296267
--===============6877748069094186359==--
