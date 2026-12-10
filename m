Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936926;
	b=NrIs7xO/SeBdTh2FmxSozEWNdzPeQrQQXW7DucpQfOcSSXkCzYW166n6c/eBmskByU4c
	 oH0LOZ+4jxh5dzJ13WAB+aGUJRfyhisUCnvFau07Co7MrILhXXzrHZdzVuJQ879h+LYx8
	 6TF0+YNqxVuQcYfDabtfpJM/Qm2kHsd4PvV8V6zPLpxvnYkSuAvQCMKQ0oVWRmbytzOHd
	 b5iytQWpPEWuI4918W77s7HUDSBgCAOogEGXUnCVH63FBxOLBeiIhwcaqbBBDFKKdq6/F
	 co1WAZr5necBMFdupuUBuGWGK5hUpDjoORMMlBtxXKQ67xXBeOPs3TTzBt386O28uRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
	b=gqZYcT6DFqP5vh5G3LvTs1zdKU1iCvLslAxntGKVXtt8q2MJqY1kXunyKRpoqlhWQx0m
	 2Vt7oMOkU8fUcCTawWo0CPx2GcUVo8GnWOM9zqWbvWG2MOYxPoWMcDMDVyFc0gc0rlw95
	 z6o8b97vJe/vU/hG8lJEvFZ15TUvKyZk0beNZFoX9nGp2YKrgi8gg+AQqVPM8Pw6SB25w
	 Q2MJd96AvtAqH+RK7uK6aVuijI6JO/an3Nzsgcq0uhivU+zc/UdTke48NPsI84/8BW8nE
	 /SBnaVVMBdu9t4m/gYJ9CPQkiWm4xPaIFpU2TNWqbuUmwc7smIQfg0AXloVTQKmjG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D8606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162D8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=b2D5SSMC
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b6b22be970so43786b3a.1
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796936925; x=1797541725; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=b2D5SSMC3OOFj5q/DSjfnZF/MMQGhpfn+xM7N1Lt9/uhwY0eVfHCvubIfojLd0+hq8
         M3uebYR/WDntmv7/jl3Q3k3B7/2NFgYZAHB/u9EOSP+T99TXHVV5tFUmmZP8R3Q+pU8Y
         y+olitmAH87AZFkWwB/8K/sp/ylu3Tpd154P/fTub4kq908M9NpuLLVKPGEM0YIypZti
         Xqbuq0EmyApOGDq58eB+tMDs6569u5EOXIvthsGZxiPNeJ+Rjo7ouqKbRxgACa0I/osA
         udM2k893Mc7tu7YjskMgKSxE2bVzyySM+yynUMK7DVqPSfT8tbGi6JPXZu8kUoM0Zl39
         PsGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936925; x=1797541725;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kuVIf+fYVbj+UmChhwz7oHvS2kyHGFOK4jjd1IuwzB0=;
        b=K84AakWBkvPZpZbQXRJTtZU9cWbkGHm7DmrdpZ9qxVClelf6vgjG/12i41g6rEGXP3
         BOoOOZdvkFm37YdaMEL2TPkXWWKj4qY4Z9t4kVL8obufLc90WL/CNQOIY8xoq9vA5v/0
         XyLk20/am4ur/RyD7GTDZqGneX3y+B+0PGx8sJZaYEFtZj5ukVmuPXTJx2rvDwASev67
         yzWZqR5yEKSJTDU0aeaMk5dzu96CRaATn8q0gRlwbU8Pjqz7AQafPUfx2J8pxj1ST05S
         HOsxSrJiJ4FepzqLQv+mxQJNJNNUqWvtH4jEtY6WaOgdgM2ap2c0NGNxxQhRk1oW41EN
         iXHg==
X-Forwarded-Encrypted: i=1; AL+hErEb0iOw2/UdDWksHEU6Bbn+/3BKtZZNGqVFydbgRewwN2B4qSfK252Wgk96UccCYnVm2V0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQ+8VfE/9ZZWZKLkBn9e8dVjirI9+wFSLVj/VtrtUBM5zBnLLb
	fS2gQp+gqFslpOQKN8Xy/3TCcVtouH9plzVts47duE2a1dat3kQoITG3bYidRIyRIOw=
X-Gm-Gg: AZFdTZeRxhevZ+q8P6fHxGUOrF8fjL6SnPD/Vz1xZT3NELsntzlhTAk4gamTvKBDX+T
	vct2+tFIRs1pp6CRBt6Zx1kSHIOMFgX1nXC3Iu2ZyXiiYC5jwCKGIGSiOnrOwWLxNp9kU6Gjv2A
	zIrGZLKwr3kso31wFuFQ33eurmKDgEzh70YPhkMutDQdCcPbdWFC3LO0RvGQIbjnnzErBKYX89t
	62d8F8xp4cT7+B2w0rw92wQRE2bPVT+h90x7wGPPOUA8yfRF9JxlQSPwq5DaJ+OziNXF8P73o0Q
	bVKjUt1JLqIzZcToEZkjazCL4WjHHN+jCe/rub6XqyrskvkkmCQ/wIu5IBGeDAbS7jsP1BPzBRj
	174zkhV+5f7mqpszJs4KF6MgE5zyjZgu1WH4eOg19Hi0Z0HHGE+hmDS0+IcuoCGcIVGa0o1FzVm
	u6hLf+GcAYzgskdeh/OLsyN/XuktBazf0VINHupRXEoKJlO9mT+7Rwf6zvc7EhLgOh3CnomA/C2
	nF+9zlvW6pm+Z1fZdwvDvHu9l62RyoeTyMCfQyHZjtiyYq8rjHrAnkoHa1APt0QY3r2HRSRK3lt
	gRCuf99QPQZW/J973IVZ7vB4cu/zCXZ4GTgd1Hyeag0=
X-Received: by 2002:a05:6a00:2d87:b0:8e1:9cd4:ce41 with SMTP id d2e1a72fcca58-8e7c40b8f15mr745728b3a.9.1796936925195;
        Thu, 10 Dec 2026 13:08:45 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:71::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f283f41bsm155280b3a.44.2026.12.10.13.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:08:44 -0800 (PST)
Date: Thu, 10 Dec 2026 13:08:43 -0800
From: Joe Damato <joe@dama.to>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
	mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com,
	cratiu@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
	john.fastabend@gmail.com, sdf@fomichev.me,
	linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
Message-ID: <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Antonio Quartulli <antonio@mandelbit.com>, netdev@vger.kernel.org,
	saeedm@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com,
	leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
	sdf@fomichev.me, linux-rdma@vger.kernel.org, bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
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
In-Reply-To: <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>

On Wed, Dec 09, 2026 at 01:42:53PM -0800, Joe Damato wrote:
> On Wed, Nov 04, 2026 at 08:52:41PM +0100, Antonio Quartulli wrote:
> > Without cache injection (DDIO/SDCI), the first accesses to a received
> > packet's headers and skb_shared_info are DRAM misses, and the
> > net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> > them. This caps the packet rate of a queue.

BTW: I just noticed this patch was originally submit over a month ago. I have
no idea, but my guess is that it aged out of patchwork (?) and you may need to
resend, but I really dunno.

Before resending, you may wanna collect all the tags from this thread (esp
Dragos') update the commit msg to add all the tags and cite the various
performance numbers reported by people as evidence for getting this
applied.

IDK though maybe the netdev maintainers are just waiting on ack from some one
or something? Not sure, but if it were me I'd probably resend.
