Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324326;
	b=iz/e2qqmqCdPPQd0D4ZrHLuDG9PoZe5oNKmXZ1li9NvYznevSAYilT7opLeDlzyE5Pjx
	 ZS2XQ0DcXs5DycVmi+gdgOTpVQtUeeePrwCGpk+a9r5L1gkbk193fwU9S0N/YKNbRJ372
	 QD9Dh+6ilRVv+Rw1TMs1qEHH7fgrF4ZDh3iLIL1Xhr0SUYrdytRZ+6JuoZUhSpJJR3U6c
	 Z8gSyOUTZiiz8wgMdXgytLTscZqtUKf85Pw3GlHgcdJu0AzFVWDrPldn3K7YLl8fcar28
	 iU4o6BlTO9FgC5Yrnhl9Tq1r5yGYyM5tcyZ9+5i6szeMoeVpW3AZgWOL4/zOBNgPBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324326;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dSXeJeQ7/lkjLcpJpAEhWilwNYPi65Eksk2cVHej/1k=;
	b=qOU9TN3AM6YEKuAQObzJXFhh3gna/w8v9c+ZE45Kb8z6Nk+gPpQbLiDtxnKUkAc6hDWS
	 oH6c1wqPCvUEu5UqWtDYXdMas/1Z720RZqWl2Anef9LB0ZjjWpRCnVUHpFXM5QLnU9rO6
	 /XR9FXVaDsx5NcbM3CPRGm3rNfoJo1Y6LockZvsYDrAm3YW0/XWeh3rSKXieJoaRzW8jz
	 vlOzB3QHrTDZbUKr9BzrHt9rWnnsfEKcXwKUeOXHhGb3+Phu4+e/z6Fq+PdhT51Q3Ibn8
	 U1PQRGENDjhQjEZTLYXaix6VmlIkch94hY8vwOrqKn1KitLst1kdrVFg5LeIVeEAGhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP9wPbv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78702606A322;
	Thu,  3 Dec 2026 18:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP9wPbv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7901F000C1;
	Thu,  3 Dec 2026 18:58:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324326;
	bh=dSXeJeQ7/lkjLcpJpAEhWilwNYPi65Eksk2cVHej/1k=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=OFP9wPbvFOz95LzX1GsDy/SbESs7pR9I+XuB9raGgdNrk2x5cvaVZGbNCWjtTrsUV
	 Hr/Z233t/CGu7s1R14hPjizdG0e+2bOn9JLNeFobjx9MLJpyX+FOIIftEz6H/VDvgk
	 1zxiT7/js4a8BSAMhSsH85zuaWCDwxNc1M3QnTb5KcKdTSHn/lGGlWf9I8/fPUFO2p
	 I4rees0mgsf+GEllSvzNombDYL9zCYLCRJKclOQ7nBGnPa7ZfDOhW5UOJ/rrmTGkS+
	 X6X7/mbVYl6Ugptjv0lAZgdbmwEHWO7wL4KBbfBtXR3Bby5RskaslX1xtdS6tG8IHJ
	 QpzUYFtALNPBA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 56655780043;
	Thu,  3 Dec 2026 13:58:45 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 13:58:45 -0500
X-ME-Sender: <xms:5bsRa2o2ahmeSgCzaB5SYRUg_FFQSN0b_aThFf3IcwgN3Qc7iVw_5g>
    <xme:5bsRa_c6YzDrnYT0BwJ5Vz3wxlxN5pN2hq_aTQCul_PFYUKmYX8cZnsW8kQpM_l0O
    Yny1jFFWB12tWUVb_0Q5_Y0ui3CFjrxTKO5RvzV49boR-awaPMylwMT>
X-ME-Proxy-Cause: dmFkZTEgVS0vb0cONKnr+rDKp3A/Rl410Immy+eixCIQaUGGK76T7KWMyc2fR6gy9JCFoB
    uyrsswLgXZvpWnyisSWKLlts8GaAz0B3p9lK6VDwnHsmcDHcX6Ew4zfmk3Wit8quhx8PaO
    PkkJxTzzZbyMtxyGh7BCvAvWHvcTDtOqESgWSQOzJYNvSp4lZar562w4/tluoByTlcUX/7
    +HYXd+h9o4/zTL9zPZK9KW/SmxJfattduAE/IsOUIXpg6HsUXJ6j7pNm4VMO+tPtxezd3g
    aaqjfpWbIVGiHsPlTFfLl2H7jpOXJhruWcMD2OLi+1U8yOpG9p5BqWvHAy2cXoYBD22Hcx
    Bui7z46WbDn4IuJYmeX8Jy/i79BlJ1IGU84/WxVT+hZqR1+DSHcl4cbWZAJS/xLopWduy0
    b2JSW2q8KM+eASsItZ3/cEu6rJ+6nam1zAu2ekzsou+A3QLkW4P9KchU4U8PZlZl2c99E6
    04WxZmXk13YoE3AK3ph+l7NTszrW5Bsxu5SPPjaxcwi8zKu71Q8dM7e81AmkUuBAGwX0wN
    0L9j0CFEnTeMP76slLpOGn0MRpXuReuuuHWiwRRvtA1muOS6m5lWswtDDho1+YBAyHKfeX
    7jYdnBv/u0TV6qH3lkBKdJT9dyZOAy922TH5MK6QBAY8qnVujYpW+GeqTcww
X-ME-Proxy: <xmx:5bsRa32hp1u1nf_Z868YsiOhiMlwk6EsYQ_5M7Jzd6iaPKy7ALHKMQ>
    <xmx:5bsRa_Bpruq7y1v098O3kPOIAq_zDuNf4eLcU17mBMIyK02zfBXsZg>
    <xmx:5bsRazcD6r4ds9WX2PCQ82KAUpNsLJHbjnQlvQuR_6rTakixh-lVtQ>
    <xmx:5bsRa84JrCiIp45DnMcCm6124uKPHzkPX2frIWJzdP6p5m9XUODA7Q>
    <xmx:5bsRa2WbuthxChU-VDAdLSwm9kDpxwcGFxQt0jKls4GXlb2KT4tXtvZ9>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id F05AFF60088; Thu,  3 Dec 2026 13:58:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ACtCgDsE4Ed3
Date: Thu, 03 Dec 2026 13:58:24 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 bpf@vger.kernel.org
Message-Id: <1796323398.1.48697.4@kernel.org>
In-Reply-To: <sashiko-outbox-248359@kernel.org>
References: <20261203163126.48697-1-mason@kernel.org>
 <20261203163126.48697-4-mason@kernel.org> <sashiko-outbox-248359@kernel.org>
Subject: Re: [PATCH bpf 3/4] lib/buildid: check the file type before __kernel_read()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Thu, 03 Dec 2026 18:13:35 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can S_IFREG stream files still reach __kernel_read() here?

Yes, a FUSE file with FOPEN_STREAM still gets here.  But page faults on that
mapping already send reads to the FUSE server, and this patch doesn't change
anything for regular files, so I'd leave that one alone.

-chris
