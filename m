Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874350;
	b=fMrxkzUo2shyIZVB+n8RaUvqhCtycvZV22i4Wia/q1NMgvn/bfuR47Wc2K7xq/LJdkBE
	 OBCmTRWmPhpGG+GfTfDG0neMt1QJ87ZkZJIcq66MhAQ/A1DaYqUhKdB2nLX+On3L/qWu2
	 BDRvN2VkOO8cvclnyuw9t0QOC+F7EgIMT66272lQ97znzVZECZjm/LWqExXvSQKvPV5jd
	 iAob6aKFEG9Nev1JU18mrpuZPtUQHK/IYisQDpdH1smeOntEaRka9fXbWoGKORPEBQHkH
	 YJJcLC0zUERNlkZ4vYpsM8yRNe8eRlajAv4zR5KoKo9gATIs5CzXyFf0iVh4FC/0Xww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
	b=YPkZ4wqCTYwRDD+6cOJ4sMw8GGQG6NHDmlLV/ETNMe2n1wUzCEZ19aAYwwjwo4A9PIvX
	 g+EWxm7VnAQ1MbCs3EFLTcQd1CJ5b1nX/aZ3n6qlUv6MblTIMAe3i6gxKlcQRagstEGbp
	 qr6Bs2izwWRicTPwZn86LMLPgrP2WUNPSq0y5hcfidQm/Pl+xBRnO7XFtnpihF36Pxpu/
	 C/oQaJYhIQ+fst3fKXfqH0cCOrVUR3q3FbW9x9AC45vYvt0B8wLjDvotyKOcYCYfCVFqh
	 /zxeX0xJJFM9SnQXDZtKCmuyqLvGYD85lVlKjZC4uk0O6Kizg3y1e+Kah5qLM2QKcmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74254609CB3A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 17:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74254609CB3A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kanfFa4P
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2b60so66165ad.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 09:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1797874349; x=1798479149; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=kanfFa4PmMojJDpwjhig5RLOFpjiU+8Ki4Gc8ZmDG4qnicaqS7A/JUDfQYhrspVUEU
         i4NEVT3LrjSSS++Gn1gHt/v5TlX+78U46rKK1rWrMA4q9tN/RUPQT1J+DIR0kiHlLzHE
         MCZ/J0YMeGkes4zeIw0LXo9PcsPEdCJy+aqvmlGmyQgPURoBfwmir4yAyVkUXxVvsnV8
         zfZEWdsPbEw1Eo1uNylOZ64wkI32EM/SvkK7CK4m6a+yFvqXyrv/AdljvOOc6IeeyZ4k
         SznjBmxf4clq2iF4qOFr3rAZdwPIg7Qy0HLrY7h+9QwTs/dVLbxbkEztw3YctvchW5vO
         dE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874349; x=1798479149;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZ1GxMQ/voure6TaJfulTqxrdk7+UceNZUuVR6EYIXY=;
        b=qXfmebV61CJ3Ic+PMJwAkGB3uZx9EdGIpD70Me5aaSPZv2BJQ8nqzLnVrr9O5YX4ap
         iAvNZZinu17OC9XI33cTnDjuyCKAQ9ltku8oQBi+iXr0YRBL4DiD3yGX4vdkKx5WPCcr
         cQYHt3pxymqR0p+jG2Bhu9qnwmd3Ya3REc47UQcCTXaRv79DyMLCvGc1qCgS4SBIAmDs
         fdQwwYlkW7g2HlGBRi8AxZvn5ZIrxJFKyVqYLm5VIzAy647JeZKEoQ2edy/anHRXsHZC
         ErU6UEnJl4YoeYaNK8WioC2J26MlG0dDtYbPJIabu50goTr6cw2uPAexbnrrtZP9iZRs
         M3MQ==
X-Forwarded-Encrypted: i=1; AL+hErH7FhBka1Em0XEQbPyCdRsvbKuVtYIqUqpjO49IQM5pM2qxF/MmZi5xORXvxxyYcArnE3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhd433gBVDX88iTPdzsOPN/9r2kunPYyJN36iva1diA/mDzb05
	EVoaEdMLZTQ/rKKHAmqTPEjue2WePIVm/Hju0Z09s6gYe5A9RopOeZJwXB6+MUYtoOA=
X-Gm-Gg: AZFdTZcReeyKXSIoEjrjot/SRACfIVZsCdFFgm1531QWEh0M4RqJc8K9BOVMyHm2DvR
	eXu6SzR6czmcqxp4WwaKEQevkv47Owg01/ATpqCp4qXC6PCth0+CaRrneHF2Y/es8bfNAhVWFIx
	y3taihZuxKDBh1W4yfYmL3fyz8V+wK1J+1e4xk8kXGuuK5CzE/0IBRdombiN67MLE6U0SnNbdf3
	/NsB9CbUt6TveKd16SJ7wepukq0+0kJDBKn1MwgigDprb/1rwnjty+MZ4eGMnOshoU5sNF/VS97
	LADrhmbqx6vzIfwWWwC/LLax7mXAOu2KOZ37n5Swv5MTwLoEICrE0AB/E53jqlGT0w87feXSUw4
	bYNcC0LTUQKotBEzDouIGdMCAQjYqOOKnrQVY6j0P88VEHyb9jfVXiB6u9Sfdjzn6TtqQf81ol7
	dJlSb9aP/jXrTJ9/xZ1SfB4tYc5KSZdcjuNGtnNtox1ZjyQSKG+duAHH0Et5UobczpOPckPH7vB
	0hQFhhYiTtRF3fvVqf1w4268dyLzPCrqIdIGw7pVM9NcqDMz/AbxhjqNZKK/F3QMlbZtSvZ/x4Q
	GUVKpvUcUFMNMRIW9d/afaHilJ8EJsuo1/V6DvlKbW6luk+Z4mrUZO69rFl2lW//
X-Received: by 2002:a17:903:4586:b0:2f5:3da8:ddc3 with SMTP id d9443c01a7336-2f58cb3c4cemr60867395ad.3.1797874348688;
        Mon, 21 Dec 2026 09:32:28 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:42::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f715e8eae9sm36474995ad.58.2026.12.21.09.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:32:26 -0800 (PST)
Date: Mon, 21 Dec 2026 09:32:24 -0800
From: Joe Damato <joe@dama.to>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Subject: Re: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ is
 activated
Message-ID: <ayliqIKQuP5yww4+@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Tariq Toukan <tariqt@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	=?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>,
	bpf@vger.kernel.org, Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Dragos Tatulea <dtatulea@nvidia.com>, Gal Pressman <gal@nvidia.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	Mark Bloch <mbloch@nvidia.com>, Nimrod Oren <noren@nvidia.com>,
	Saeed Mahameed <saeedm@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>
References: <20261221100252.3190641-1-tariqt@nvidia.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>

On Mon, Dec 21, 2026 at 12:02:52PM +0200, Tariq Toukan wrote:
> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
> 
> Point the pool to the RQ when the RQ is activated instead. A new RQ is
> activated only after the old one stopped receiving, and is never
> activated if the switch fails.
> 
> Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
> ("net/mlx5e: Fix XSK pool corruption when switching channels").
> 
> The use-after-free was reproduced on ConnectX-7 by making a channels
> switch fail in a test build, with an AF_XDP socket receiving traffic,
> and this patch was verified to fix it.
> 
> Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Nimrod Oren <noren@nvidia.com>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en/xsk/setup.c | 2 ++
>  drivers/net/ethernet/mellanox/mlx5/core/en_main.c      | 1 -
>  2 files changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Joe Damato <joe@dama.to>
