Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509672;
	b=AHkdU79/dHIh+87Xg0ATizz7go53bpU1Zg/5FNTx867HL7Ny8XmB24XiZmBgQhndVP7U
	 AtZvKiBPYJ7jqiO5hdNhyVGwwLRWGb55uaqSQWmO7DO7FAg9urqx/imLEQ4VAVMKICyAH
	 wXOZPDMf/Wq+j+xfP7Qs+gFN3jayv4ducXNBX7pT2aRx23Ivao6msWAzJQ/3VJqf5Htvt
	 c3h9sV+sClrXrquFztAwAJWHeERmg7qp9twE5s34qFK2xVY0oHoe5WdXdludxYHa4+inn
	 ZM2G71ioRv46F7PHKgJbwQqYI+0pOgnwjKLWX+hpFuOK+B9E4+36H/VdWLSgaNdrnfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=h6JhVtAIukHg5d6/WeL9XKjlHlohsTodgLzSoRyQVlkFogS37Xk5D7sLLAW8+PBBTVo9
	 YsO3QX3iI6ev7S73DSGgbFKqoQp65MGp4zF9fcx8P6ygmGhDxlRLVgtyClumq+fsy28YS
	 3w7BOQI+vJyFVJ4pwEo0W0ikkfCU4VBTtRaQMXO5QD3MvHB7F6kclrvEXj/P7D0sp7q2+
	 z8f8wnMH5SBzHEtWcXaU0TgdQ+gZmpE7K1dmBxBXrt2txe5CvBFtchKWBOsgFf2fsc2jV
	 IG82U+3MbNEdjh/XA3ztWYIyn0miUQaR708TfoJuvgi4EnDxp6aZ6n6pRP9d78mxCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whdrvk+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECF6606A31F;
	Tue, 29 Dec 2026 02:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Whdrvk+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A7031F000D9;
	Tue, 29 Dec 2026 02:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798509672;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Whdrvk+CFBly7LH2sf0rSyeaeKCafYOWxuaybjJPrl/dvDQ0PFLsYtACLnfHKmE8Y
	 hletrlvpENO1vFkvbVm/PrZnnFF9AWpxzPEnogOAziusZnDzxHkEkXLs19rzEcPCZ6
	 AXhL3JFvvQewNg4WndQGkUCzWvwlc6f+ht7LxcFwpS5uoABxa/2JivRDrAxOIRWgzY
	 zLRraW38zh40t6lwgQOwb5WquDGaKhegAHlkW5AXYcF1oORyy//zkL9KMTO30d5MQA
	 oHpEF09WTK2ocDSCVlEwXbYxTa6CPKOWI8q700NjoDFVX8li4ggfSmn7IWNtcM9atV
	 2gxkkER/iyAIg==
From: netdev-bot+sinfo@kernel.org
To: wei.fang@oss.nxp.com
Cc: claudiu.manoil@nxp.com, vladimir.oltean@nxp.com, xiaoning.wang@nxp.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me, wei.fang@nxp.com,
 imx@lists.linux.dev, netdev@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net 00/11] net: enetc: fix XDP and TX ring handling
Date: Tue, 29 Dec 2026 02:01:10 +0000
Message-ID: <179850967076.3287.11280797951813206917@kernel.org>
In-Reply-To: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
References: <20261229020022.2017011-1-wei.fang@oss.nxp.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
