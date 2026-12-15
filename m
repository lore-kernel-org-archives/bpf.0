Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366939;
	b=LtRi1IcrJsnfA7X0SeWM3Im1vyLZztJGjqj2lkGWNKtHYkiK1E/6edL2bQ5k8XoPHv/8
	 MP9zKlVRuFpUxe1nM48dS1wRUsG+PO0tpDbO9lvUboOs/CCAX4g9ggACVuL0K1PvLgLAi
	 NUAj6sYG68+TuEoLfT5UN1m8HM+zV8W6HTrYMpgMn+hX9yKhaXRVC3xl1r741fITyuNRH
	 bWSX4dp/fs+2KoX7kFLQwAIocMFV6Em34/DsqI6yywr4g6uy4mdV86dAq2XIr/8BOaWGL
	 CvFhAMZ4/naILZnuvJrO1ii16yKJkZq1ecn3xSWjsmO7cSir+ot1iSUERExZAAAC3zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7VbtXY7YRLYrHgsQ6hH2Ym5nZsK3ZEvp6fFSK1Rwo/U=;
	b=tzaooreJrSIm6ENaDrwjT9ueCfvBnhCJeHWAwqrwDiFHFaRTNJ+TcWz8UGlpOE3o+t61
	 Goxszg+APX/mVUEZGvsjhwuOsvq/HckjxUa1btRBu1AE/LZCyPpGDE8SIb6NuoukwhkIn
	 vG/LkkHZ5drw37bzgBfp2JuDpGZYmFwcxRB2fM9ofUPKZ4mDRO+69J7fn8sO4aI7Z/GQs
	 gbmQxIvO6kuIWl1af6eGHTq/VBGadNev9iGTfjjga6jpHqAKnjex9+WrFnK7alyRh50g9
	 hUUxz11/TdpoeURv6bCVTHSBncXdHttDNoqXKfyrUFaTuhn4keMsz4IIPkGbB+SgdYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4Fyb1TV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111E8606A31D;
	Tue, 15 Dec 2026 20:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4Fyb1TV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B19891F0156B;
	Tue, 15 Dec 2026 20:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366938;
	bh=7VbtXY7YRLYrHgsQ6hH2Ym5nZsK3ZEvp6fFSK1Rwo/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J4Fyb1TVOWgpzUNAydurXW2LFR78NcS3+DMer47vQ0uECCukUBCYNIX2lZ22F4nzX
	 Py0ulD34S7gjAt4dfC4Krq/EDgRxiRCejmIKrZ6T0o9MfihgQla9YIWuYGjuG8Jkua
	 i0q8ZH1la/lbjp96SfiE2peeUxRiuBdC63Esdn0YOwsIamLrwsi8aeaaG5/eQ3zP4L
	 QV1Fxoog7hdVkPKlSp8Tlj5T3JfkMlwNy91jzt+CiXqp9L2n1gqY+lcsvO4+HO/HW+
	 XOH0wyYLq2JB22RDgldpNNSJdxg/6bxXh/uRlJHgbunEtO9zGjhQhSHcEhneE5igka
	 WXReeOmlghNOQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	bpf@vger.kernel.org,
	regressions@lists.linux.dev,
	gregkh@linuxfoundation.org,
	yangfeng@kylinos.cn,
	andrii@kernel.org,
	tamird@kernel.org
Subject: Re: [REGRESSION] 6.12.122: bpf_perf_event_read_value unavailable to tracing programs
Date: Tue, 15 Dec 2026 15:35:19 -0500
Message-ID: <2026-12-15-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
References: <CAJ-ks9k6jhiK4f=EvuMV1y=2mOFE3T=P-j-kqSaQSr=veLchhw@mail.gmail.com>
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

> Could you please backport ae0a457f5d33 to 6.12.y?

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
