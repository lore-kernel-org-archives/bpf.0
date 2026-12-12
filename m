Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105749;
	b=MW8LLlwkwJkTq7w+40Jk7DO4b1feqXNGl5poGygyrtPeZJkUkXiJZFYwcw+dn8nS15x2
	 E99LgLS/aDpejYcNXQP0xCEAZw4FCTZIhcfm5ekSW36yowTG1wh5k8/ebNrNBLXJRfchN
	 Vi4DSaKF9aTF6bTxH4MHYN32niOwAEFEDthJfYwgeOpQZGPeNyuuNoRkYbFvSsPVhFGqr
	 b9tI+/tYQr7NGOgNRqNZ8kgbXX40QVvRczsPJo2p140n16SBWTYt70ca7APl/BQ5Bd11S
	 VmcPWaIWRE+xXnTa/7JnOLOI7+kUivmq6cOUvXuV3KKyg6Ctibxxt2hhn0QP2JTSJ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lORzy1qS/AOLvZ58mg+Sk2Cc4oTP638FR5jVnE9+n/Y=;
	b=hKKwbm/fnaiy7espM2XrfpGyCrKkf11yx8Nzllm+Fuo2qebU1QMIIBFkhjq3xYh/7+0j
	 zlhwOW15XPt2eFctJkGLEycy6bdcDVGRNPNb2UhfbHfLNU3368CasQVeeDFidetZcJs0C
	 XJ1IIgnBRBxnFLOfJMjeFI2tRRLMb1o34prn2iju/wq6G4gFOVC7HcYWQGG+BeP//uyR/
	 YYwlQ3S/GmBBFv9w1iLQknEJxGGyCa5yQxtEiVeWkKZnCM+01wZhzSjhhQfRD3EQ1M82Z
	 +rv7g+k9IYUQggchAOD9CYvNTqJe5TUCnP+ykNR1YdqEsit8DWXiw3h3Um2NyTNjsqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY9BPidh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE82606A684;
	Sat, 12 Dec 2026 20:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QY9BPidh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640E11F01562;
	Sat, 12 Dec 2026 20:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105749;
	bh=lORzy1qS/AOLvZ58mg+Sk2Cc4oTP638FR5jVnE9+n/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QY9BPidhbxIIW/qlaiQftXkRJahNp91UwWIuvxXmKzHRYh4aH1Cn1XBIlgDWxz/IA
	 hGKosKv0SvdPNo/zoiSGfp/ZshoxfuXBT4OG/y0xQe1potSKhIv/aABE5HygR46NxX
	 90FqkJ1RHf0btQnvNVjW9v9HWg5RSrhwkFtAOtoGadOVaCxYmgd8k8f92y1+5a0I9l
	 AIHkbvQomQTeHzEfD1GlkQW0+FhHBOuWFiWd2U5GWh4P9v25DYNljyVin4Ed/rwEeE
	 0+CfYnClRkxPcKfMJb0n9eQVzeXBogksNq32HjYX9eU3XLqEntZ5Wz6hTpEb3ylVo9
	 3kfEWbZocD2bQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y 0/2] BPF memory allocator fix for 6.18.y
Date: Sat, 12 Dec 2026 15:02:01 -0500
Message-ID: <2026-12-12-1-daily-reply-0017@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
References: <20261212-bpfmac-618-v1-0-d9ed5ce01370@certik.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This backports the fix for CVE-2026-98789 with the upstream helper
> split it builds on.

Queued the series for 6.18, thanks.

-- 
Thanks,
Sasha
