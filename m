Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892712;
	b=W8kj6t9ZqxWXAwE5Il1qv2tfwIe9k8WhcIxxGbwD10XzSU3DZeVg7U/WPcLkMmjNrO8W
	 sboFnYZBID5QbvZ8LLVOmCWCzwWrIUjooG5Ir19GdpYYGsHaHSnmOclZXSWWBPi6fsT8s
	 YSm1lDVgCWdOmwq+tYHgj2WhKwMfpigJ03JSUnQjhxkrDk45BgOczGgQQte3vYytDYBXj
	 27gqSenLcxsA1d2zQCuKEYmaBjq2dyFs2TF/2fZUW415pzBrqoJwSF4eLDn441Q0IJz5u
	 K1jhKnPTCKHJTzk9sGYDQAPenZxQ7iA02qFIdRzPEPEUtNMCVP4Q5LrqvGVzewfF1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3xFeKteZX+T9qXUIp7PS59/gYo5ZD/zdiIsdVz5XzIo=;
	b=zCSQ0siQ/eDZ8gFnpgf0qSFplIoE1AG7euDysmqDTr4yFOjk/tiZ23Q5iwMel927l4Pu
	 JyUh3d08VyIYciominJWlglKf7Bd7PE/4LQGzEka51xl3r1TUZpErdu2snW4j0aVrmG7H
	 dqM1T6kR8F4QDerx5eSPCSvtlyzTaanWwBybcGyp1J/q0VvA6kNrFiw5ITaJnhmSfV8Mj
	 RZuhd7o+iZN1MLwjZPXKKeI9n8cnzZM2a5bjvh/8dBZliQM0PBsOPUvZf32pOoVUB4IAj
	 s+J4Ca5OBUEg5UXyec09IgQMEyWwyqYSf2OOWiphK1FnUzmWjPfrto8g9RYrVxuce4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+AmdTWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD4D8606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+AmdTWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 866D51F0092B;
	Thu, 10 Dec 2026 08:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892712;
	bh=3xFeKteZX+T9qXUIp7PS59/gYo5ZD/zdiIsdVz5XzIo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M+AmdTWgaW5h0WF0j2YMPo7RWl8lO6Ran/8XHiK169vmvMgGSAF1iSKwDHiEycHUu
	 LKwtX9a9vZjMHrMksPgBdPriTW+MJTYDZTmgnj2dzrp1+V23cYtDjUj/U6Mwddf2UO
	 iwDZUwP6HlmP6+jEXqfqf1ceB0Xwm+x85dAtHP1q3oAI1J/m/t/X+BQFlcKjfPqGdL
	 DDbx3n13tVlrpSj5KNnfMQW/6TfWxWDMDbPjoXx58dqU8Y5kYZ263nn4DabHRXE3dL
	 +kmQH43iRAYaxH3JWt2XIWCu/PzmrN/SPfgtLB2BwhPhe67mV/CdLBUJX0j8dIblKt
	 7xSc9fltEwRJQ==
Message-ID: <sashiko-outbox-260581@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3 1/2] libbpf: Fix integer matching in CO-RE
 relocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haowen Deng" <denghaowen59@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261210083724.1489-2-denghaowen59@gmail.com>
References: <20261210083724.1489-1-denghaowen59@gmail.com>
 <20261210083724.1489-2-denghaowen59@gmail.com>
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
Date: Thu, 10 Dec 2026 08:51:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] libbpf: commit log omits that bool matches u8 and long matches
  long long
--

commit d1ff5133aea9108e980882ce15f010535910891f
Author: Haowen Deng <denghaowen59@gmail.com>

> libbpf: Fix integer matching in CO-RE relocations
>
> Clang and GCC can give the same integer type different BTF names. For
> example, an unsigned short parameter can appear as "short unsigned int"
> in GCC BTF and "unsigned short" in Clang BTF. Matching the names before
> checking the integer representation rejects these equivalent types.
>
> Match integers before the general name check. Require equal sizes, then
> compare signedness unless either type is plain char. The kernel builds
> with -funsigned-char while BPF programs can encode plain char as signed,
> so allow two plain char types to match regardless of signedness. Keep
> signed char and unsigned char distinct from plain char.
>
> Codex assisted with implementing the proposed matching rule and
> validating it with the CO-RE selftests.
>
> Fixes: ec6209c8d42f ("bpf, libbpf: Add type match support")
> Closes: https://github.com/libbpf/libbpf/issues/995
> Closes: https://github.com/libbpf/libbpf/issues/996
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Suggested-by: Andrii Nakryiko <andrii@kernel.org>
> Signed-off-by: Haowen Deng <denghaowen59@gmail.com>

[Severity: Low]
As reported by Alexei Starovoitov on v1 [1], should the commit message
also note that bool now matches u8 and long matches long long?

Because __bpf_core_types_match() skips bpf_core_names_match() for
non-char BTF_KIND_INT types and compares only size and BTF_INT_SIGNED,
_Bool (1 byte, BTF_INT_BOOL with BTF_INT_SIGNED clear) now matches
unsigned char (u8), and 64-bit long matches long long.

[1] https://lore.kernel.org/r/DNBNI47GL7FY.2DWVKH64AY4SL@gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210083724.1489=
-1-denghaowen59@gmail.com?part=3D1
