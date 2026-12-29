Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584878;
	b=TXqCVH9dhUXZzMCnz6/LskcQyRF9kerLjwsilXBB5DD51vj2SJB1NnVJXLGyjl1hPFcq
	 J2eyGw0AZU8HLpRTxdllXczd4TDYeNRFhIB9TuSsezIvorSNx2gE8S3QOngUd0ZFfixCZ
	 BS094/G+K4eYN/k3YYBxwJU8rL6HPNvhshg0wE9rYalf+vKy63jDExasqHI4BcEDCRI9X
	 ya/jwAWvjBUlIW9vQP7kql+926xBsaduW/xs45yiovc9yaE0tagGcW77bZqC/8FXy8gKC
	 Ec3GPpL7WbR5UJxYbUdDMo4+xFBYp7YoZy8k3fTgZg4gIopZyPOc4Du3wdyDQb/g1wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X5svHaPOjBXtheZnRq+Qc0ddKFUjren5iqQ/tzfpL0k=;
	b=YWwA8VdQC+iSU8LX52Yv7K3BDxbZxTNHpdQOsWtftkldV9otxhaf0JiAigEWNkWniW+z
	 DJkf7gAtwRmD0t9Zz16n04VMYcymd58fIGeQn7Fhcct9F4U31WbekZsGy0WHQepLkq3EQ
	 Whjmcv6X0fFlZNuyWCOfv7et42Le29uG9Pps3TrRpsMjZOB+EMcm1k3OnHGrNVENcWysm
	 QsW5VCwPjwXRA2hQGEIt81NNm62MQGUx93fg6r8klLyxNxSsCcJ+rPMMEwe+wpqBpy11g
	 q86toLce1/F46uuKRDo2PmrN5G8xyEvIwaDKUf+gBVYgGe6JzCyYGqG2QVng9lkR4BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtVjeSQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C03606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 22:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtVjeSQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD53D1F000D9;
	Tue, 29 Dec 2026 22:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584877;
	bh=X5svHaPOjBXtheZnRq+Qc0ddKFUjren5iqQ/tzfpL0k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LtVjeSQG5FzvNgbEp8e4ZQqSf5mS4FoN3eGQsqK9Xxona07uOgJ+DpkI0T4/qBcGL
	 Vq6hwaKXlA9RM1KNP0pdT/A0enJfW4lqFEDRNHdebL+CJ/VgQFo/6IY+2V07CHo/F+
	 qwn5IPxz5OpwBsUrEylEwqOqu7WAfEB18glajT4bsi0/IWvtw0MCDEPE9bIfj2QYZj
	 reZNmnOJOT3VgJf4T9vq8LfJP21JWf91mBNO2/E1PO7+TQOvhQbVe194/H88128AWb
	 TLpqf/6U+79fn89oMGYdb1UsL4xj9ucr7e6zPzIdkzPmmgFApCNPuKL4bGawVto/bR
	 ts2OGafl5B6PA==
Message-ID: <sashiko-outbox-292150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/3] bpf, powerpc: Fix 64-bit right shifts by the
 same register on PPC32
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229224323.1656722-3-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
 <20261229224323.1656722-3-utkuerol71@gmail.com>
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
Date: Tue, 29 Dec 2026 22:54:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf, powerpc: undocumented src2_reg_h fix in
  bpf_jit_build_body()
--

commit 507f8ab72b0fa7f75fbeb3442e2b9c7e0a2b5f22
Author: Utku Erol <utkuerol71@gmail.com>

> bpf, powerpc: Fix 64-bit right shifts by the same register on PPC32
>
> The 64-bit right shifts by register write the low word of dst before the
> last use of the shift count. When dst and src are the same register, the
> count is overwritten and the high word is shifted by a wrong amount. For
> example, r1 >>=3D r1 with r1 =3D 0x5892c1e70000ffff gives 0x5892c1e700000=
000
> instead of 0.
>
> Write the low word after the last use of the count. The left shift
> already does that.
>
> Found using my test setup and fixed with AI assistance (Claude).
> Tested by comparing the JIT with the interpreter under qemu-system-ppc
> (mac99) with BPF_JIT_ALWAYS_ON=3Dn, over three boots each: 105 test cases
> gave a different result than the interpreter before, and none after.
>
> Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
> Cc: stable@vger.kernel.org
> Signed-off-by: Utku Erol <utkuerol71@gmail.com>

[Severity: Low]
In bpf_jit_build_body(), the BPF_ALU64 | BPF_RSH | BPF_X case also changes
PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg) to read src2_reg_h instead of
dst_reg_h.

That fixes a separate bug for three-operand fused shifts (such as
r1 =3D r2; r1 >>=3D r3) where src2_reg_h differs from dst_reg_h, causing sh=
ifts
by 32 or more to shift a stale dst_reg_h.

Commit c88da29b4d2c ("powerpc/bpf/32: introduce a second source register for
ALU operations") missed updating that operand, and commit 19daf0aef84f
("powerpc/bpf/32: perform three operands ALU operations") exposed it.

Should the commit message mention this second fix and include:

  Fixes: c88da29b4d2c ("powerpc/bpf/32: introduce a second source register =
for ALU operations")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229224323.1656=
722-1-utkuerol71@gmail.com?part=3D2
