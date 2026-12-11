Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015406;
	b=h7QSX+VWyIGEdO9icFVqOH2emrZ26AT4xUZTLhunlaiCeilEhkv2uVln+KALCW3M/gQI
	 bfCHbCf/zzpWFhfb4MWM+vt8ijL3NVN1PtZb3PN/9FGYpdu0AXjthJqAsJMh7MlllqVm9
	 oJRgyDEav4qMcULVny2BvBOl1r02wDkVnZqnwINKOofoTRFqFrDYzwzB1j6TYN4jGf8TP
	 42jkeDzs1/6AthbTr2Tpk/NvVxRFdnbVEatY7NgHGjRqQX5rZJpBRvcLJTDKtwngbOGSK
	 6qUKVPabGkCvgCmxnt4DnjcKJCHi4lDd3RFSL9zc6NJWwrUVjRVMXmkkAnQ8NcKH99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WJPyesomk7fxIqnf+NxokNsbjLI4srDfBTIb36Z6JSU=;
	b=1JIeKloEtn9YZMZmESu03A+kT58cfwCTx7PhJluMWkkDCNMz/2wcv0cMDl7HcJ7ozrgG
	 +hRDdNbW7ZU24r1J3PcBwvEWjs2bi2BXNBGtAiiZnW/h71C6pCaZ6D60wADyQ+fQY4/JY
	 JVUXtd4V4IOYczXF7h0dEFGecvJVALppOzWw/thhNZ2LO82E+/ZitpT7fUzQhXOTnTEPH
	 BSuuJT3+ZOW5A6H6b1/mKSv1TuiCGsPU2Hc94v29Wn+Be9P5f3zu21R/gv2epDHZJiX3F
	 4B90A0mqEpxSLDHBghA+q4pKPreCeu8cg5xX7n291CFS5ItyrLa4tOvm5EZoZ7qC1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Huc2ZJAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7620C606A688;
	Fri, 11 Dec 2026 18:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Huc2ZJAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B23F1F01563;
	Fri, 11 Dec 2026 18:56:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015406;
	bh=WJPyesomk7fxIqnf+NxokNsbjLI4srDfBTIb36Z6JSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Huc2ZJAQUqjn9iwp3jXfLL+X4dAEx7X76+nvdWINPP2y0mhvZWFkXRpc/xdT536Ds
	 EeMLTGX0bn5/Z40W20gvBBjn4biZ2jD4W8PGJdiIODLZ7+I2IxgMziLSbmY+FLoQP2
	 RwM9gTDtjmRPiFzcQVxWysUdZr+CcR1BrGDNz+oOdgeozzKm1ONFPBSrIS1rNIGP94
	 uAMUClRuwRTSfEd0GW3pa3SvUt50HzaoRHv2rEAUfFhT4DHg1okqblpJLd0yImxOWQ
	 7bIU51bM5lpfbhFGN6DPuWy5RQqPRziyYZa+/PhMrqI9du+GO/yQVL3NZLRtDC3imB
	 GgAa9ceQz+Xww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Xu Yunxiang <xyx2021@mail.ustc.edu.cn>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] bpf: Reject non-negative offsets in stack_slot_obj_get_spi()
Date: Fri, 11 Dec 2026 13:56:19 -0500
Message-ID: <2026-12-11-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-bpf-618-v1-1-1cbdb34e795e@certik.com>
References: <20261211-bpf-618-v1-1-1cbdb34e795e@certik.com>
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

> [PATCH 6.18.y] bpf: Reject non-negative offsets in stack_slot_obj_get_spi()
>
> commit 79a9172f3ab4ad8392c5e5c8944b9b7710ade620 upstream.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
