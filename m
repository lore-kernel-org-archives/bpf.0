Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548339;
	b=cJMv17HCCB4jW23Y/QdBBirNa2eK71NusNzSmy/cxnHeHXhYCvFYEhpu6IgZSaNBzcWY
	 zjssoYLIz3l15loZTekpiUV9eKW4uzeybtTxYD0qLffhbokctv/yWjjI9WKEJm9P/jckd
	 zkA/V5D5pNgTpIvLW2o/hK9WrZyY3MS1+TAjcTKEFnLNKsgz1ufNrZhqww+uXa1LmwjIv
	 bc4pSTweipC5270entZDtvT8JyN5t7HO83FRE3lZars5/GLPSok7sKBpIwzxa2O1V5FUP
	 4+MrkQG0mDCo3gmwCcfxNkEVQYzItAZCFGHhDNGG3SsAEUxorPT98CPmko2gwFYKTHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548339;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=NSyhkPtAsJH2bA+TRc3F7iZytD2YxSkLwMZI6MM6BwQ=;
	b=uSH4TqX901iFUMAZ0Cb47D+wVIknvCcRQvDLiF78WOIDEb610FrE/9i+dwphw6MVRGLy
	 0JhKsgU5SDX8Bzgr2RGiV5aoTcFX5ei82xGWCtX0AQBm7Yug5nf93OMrskAwqC6c0LsTv
	 dd1qNVbWSXpylZPP0Ap+mi95nkhbAJUqMkQUlG5Io+t/BT9BUZTDg04utSXtTS9VY19x3
	 SsRXpeiWTuYUIQGjycIfsU3lietrgECgYlPhOaFImVNeLVp4Onfw/5K42J1a4xg9sIMWS
	 ck9zhtbQYh6C0ef78vJLIVYz3cpbr70uM6tgbDE4xBYmV3M8oEekaL4daC06yJJd4EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3XmrXN5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BA0606A31F;
	Tue, 29 Dec 2026 12:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3XmrXN5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A1151F000D9;
	Tue, 29 Dec 2026 12:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548339;
	bh=NSyhkPtAsJH2bA+TRc3F7iZytD2YxSkLwMZI6MM6BwQ=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=R3XmrXN5sdIB1Mpu+jVj6DzI181rOCkj1f/13if6+W/dK5pwQNeK7jlZaSteajDk8
	 qypI0fc3cNlU/RMSyZf7rAryh4MS5J7CofgqecRPq9jJq6ZpHNcam8xGPLZN1nO1h4
	 dLgX0vrd0nlnSpV+u6beWuKzhPog7906dQyteK2wVIfy6VI8OAKz2znGTbMlTgyTgq
	 YrFlY+Qy2wPQjHtmJ6moloT2AnTCuL04g8fcAgeyiEF5MW1tgf4CxCSFngdwcE7kiG
	 JitmmHv7yzZJgEtOmIatDTJNgZZOMG8rjjQnxJlFH0rrwLpjk/DJJYUfs3OC03l7r/
	 yQY1azTuqltxQ==
Content-Type: multipart/mixed; boundary="===============3551767729034503736=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a764f1e070ef7f29c805a9e31029da27e6abdb58e074477b3762d0aee31bc939@mail.kernel.org>
In-Reply-To: <20261229120758.854973-1-utkuerol71@gmail.com>
References: <20261229120758.854973-1-utkuerol71@gmail.com>
Subject: Re: [PATCH bpf] bpf, arm32: Mask the shift count for register shifts
From: bot+bpf-ci@kernel.org
To: utkuerol71@gmail.com,bpf@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org,netdev@vger.kernel.org,linux@armlinux.org.uk,puranjay@kernel.org,illusionist.neo@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,stable@vger.kernel.org,utkuerol71@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 29 Dec 2026 12:45:36 +0000 (UTC)

--===============3551767729034503736==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, arm32: Mask the shift count for register shifts

TL;DR: Commit message only: the rationale for masking at call sites
(emit_alu_r() can't tell 32-bit from 64-bit shifts) looks inaccurate, since
64-bit shifts use separate helpers; the review asks for the real reason or
dropping it.

> bpf, arm32: Mask the shift count for register shifts

[ ... ]

> The mask is applied at the call sites because emit_alu_r() is also used
> for the 64-bit ALU operations, so it cannot tell a 32-bit shift from a
> 64-bit one.

Is this rationale accurate?  emit_alu_r() has a single caller,
emit_a32_alu_r64(), and build_insn() sends the 64-bit register shifts to
their own helpers:

    case BPF_ALU64 | BPF_LSH | BPF_X:
            emit_a32_lsh_r64(dst, src, ctx);
            break;

so the BPF_LSH/BPF_RSH/BPF_ARSH cases in emit_alu_r() are only reached for
32-bit shifts.  The is64 argument passed to emit_alu_r() also selects the
flag-setting add/sub form rather than the BPF operand width.

Could the paragraph state the actual reason, for example that emit_alu_r()
has no scratch register to mask src without clobbering a live BPF register,
or could it be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52520334583
--===============3551767729034503736==--
