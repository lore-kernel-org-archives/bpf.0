Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409277;
	b=yWnOvvzR+xTqCdU4tSJo1Yfm6gy5rpNx1z3/ZMIQP4R1DN+zNBe5WSqrktZr9HJuw1bh
	 CM/jHXMp7GPJJCdBzxX5EF62TTia2N/uAn5nygrbx+N8+C06u8VM26cFsYHFKgiTKqqhm
	 X2P6MplUjp5V/coe6zgyX5CNexvB/Mf6/OcEWruyM6rdgiR3fDFadPeWiGEaTpkfyn1+n
	 paOVHK5Pr98zeaV6b+AYK+bJr+7qGKq1zmBrXYj7IqZt2ncTK39pU/Fkl5CteXLpEKWkf
	 k8Ww+pRxTbcR75D1Qnlk9Vwtki8kGtEFiYxg2bxX5XFzw/kbYrG4uy3JE8Ra/LoHkcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
	b=FswoXy/UzpIhB0vNT1IKoPC5ZG+YEXgryieEVvtXeTCF8QKU2SFR/G5L+gGYiAFm9FlA
	 VGL+WqaWy2+C+60jskUOHQg96e3GeqE6bkYdld6nZflxWZ/TvYeuKyLaoRAAIPTKSzH+w
	 EjnE3vXjf59Bn2tJM3XvndKh2AHqrG+MlgwkvxcKqiTcS0TxFDGdE+sBZiBCpwy/wIik+
	 cVyh92jiYU+rf4Aov+jvWWrxvlfmr02l2cs3INFZHiyI5thSfaX1OV/IxOyBiCR+gg+N7
	 vVE5I7vah7uAawkWrVc8wG5iMX+P89Ql1v9FPDyYA6X+sijiNPnfXDWBu2JER3Tskwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JPu7Unpx;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D8A606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8D8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JPu7Unpx
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8253bc5a613so896679a34.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796409276; x=1797014076; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
        b=JPu7UnpxmnLi/VAvPklOkridLpB6nle59/83O2E3k4JfcsQrokbCBonxHwOlEriPyx
         lR95bwnyjQpYB1mvf4ahifllohVL9hyI1um/QEtp9a4hdbV0+XS6r5TQ6AnQaq3t33nr
         Eo+OjTrlMXIgQHRIUduJKr1AoM5oWs1Hruqp2yUAQXZ6CsWNopAYUHB8Pxe4PEqZEUrf
         JxJ0mhGgXhTaeZG+69KP+bBhcIkLjHhSn2LRHnYZrHCKoG6xbJoJHs/kvErZWO8YXgkU
         goF2SbzprC/jbcYknOnsihZSa8Drxf6UmMTMAh9CgLlCqr/Ms851ZHcsppUNS12RG/D4
         Gceg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409276; x=1797014076;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=veXImNaRLBhQ7rQlSTuhVnuhVkl37GUInXV4uQ7x/o4=;
        b=VX4ZOPaNiDVCQScpoJ3TTwvaZGF8Y2GIsDqatUv5gX1k6BQkzTE1UqSQsOK+sEqMBu
         limvcLN8kxAW60m6ZoGDw1v3pkR2/Mve1DjMyXsfp3si5WyWGqzEShpHE9wXjwFtPm/s
         u991UDvkl0ErQC3fM9wNFIgbKMQ7p6GntQMSReTUy+x5LBnyoIc5Af/5goS6HQjiDY7o
         JZyfXdhTe07dvWuzRyvo/AOkBrmUbJsrUJrr7qYNDV3kymeD6jTGR6k/tIR7OMTiEA6X
         JaWqkooKn2lGq5MSTFLVv4NqaKWx49eUISmiHVLGElCk+esjnezDiKT+ehMMx6vfamrC
         e7pQ==
X-Forwarded-Encrypted: i=1; AL+hErG5BmR3iaK8wP9nH0pCMEySgoeIsQzPbZLAD7FsYHW6Y7dhacVf39jJyUa42ONAm4+1L3k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yWXd6D2h6oOpKzJ6vtMWD7JXTz4u3ffb076fa3gJiBnNNgiq8
	5ONkU2e0M8pS6DB0htC173yX4i5bO3y+meAePWZXUhNYup8Gx03/EkzYmlECWytAQaw=
X-Gm-Gg: AZFdTZcHX8ZDrOvZmRsjA5U0IuuXo1XS9oSwlvnMmteoKpv1AgkHvOaMt7M7avtCngF
	NJTgGr/aXohSd5PUaRbkx8FohINGDa6SFJ1lPd95aq4dtMsRX6ZQcYMgGqOtsE1ikWEGVU4QeJ9
	bZl/kn3j7wytr/cYeOiD4te/E+YG/woZ3VktrNPyaX+Mv2wPwPBLZfsGkksNw6V1MLQ0f1Hkg0u
	ozvFzkSx0gVAsSVPvxF2i3Ztyw2M95z0S84jl5rMmhfCYXCaIwX4ut9aoQvv1oZCjDqfbbqOpgL
	Jbp/1mQI2Q9+epW/KzW6qVnfgLyS9hDBNlxqzvxEJRFjZm6WC4XKnRlmeEzaX1avEKu4X9j58gV
	12FvaV9d3h8dxFke55k5znl2ot4iB+ItLSvzXykzxjcgNRqxhUhUXnieYp4y7Vw5jOTVVotJxlj
	NN/nn3w5pooUzQmUZo42+IBa/q/o3FI/GF1nWBNbl0oTQe0OT9hAgtNiLv7d1wAiy5/B+IecCeu
	b1Wf+H6ap3dbR78YCT329otKe/bD5ILrn7SJ68FN6dKyAjyeSZ3fOgNZFJ+RZG0bu21cw680IeZ
	HnDd4BxMl9s=
X-Received: by 2002:a05:6820:1504:b0:71b:77ba:bdfa with SMTP id 006d021491bc7-71bf20aa492mr2334235eaf.76.1796409275962;
        Fri, 04 Dec 2026 10:34:35 -0800 (PST)
Received: from CMGLRV3 ([2a09:bac6:947f:1cd2::2df:108])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e39ef2b990sm1971111fac.0.2026.12.04.10.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:34:34 -0800 (PST)
Date: Fri, 4 Dec 2026 12:34:31 -0600
From: Frederick Lawler <fred@cloudflare.com>
To: Jesper Dangaard Brouer <hawk@kernel.org>
Cc: Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
	Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Michal Kubiak <michal.kubiak@intel.com>, Jacob Keller <jacob.e.keller@intel.com>, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation
 failure
Message-ID: <axMEDJ11lwWwpzxL@CMGLRV3>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <axLapClCVubkBxg4@boxer>
 <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>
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
In-Reply-To: <0decb7ce-f359-4d77-9baa-0d9c8f5f6154@kernel.org>

On Fri, Dec 04, 2026 at 04:37:44PM +0100, Jesper Dangaard Brouer wrote:
> 
> 
> On 12/4/26 16:22, Maciej Fijalkowski wrote:
> > On Wed, Dec 02, 2026 at 05:01:46PM -0600, Frederick Lawler wrote:
> > > In the XDP_PASS receive path, xdp_build_skb_from_buff() can return
> > > NULL when it cannot allocate an skb head. ICE currently clears
> > > xdp->data before checking for that failure, then passes the buffer to
> > > libeth_xdp_return_buff_slow(). The return helper needs xdp->data to
> > > find and recycle the page-pool buffer, so the NULL pointer can cause
> > > a page fault instead.
> > > 
> > > Leave xdp->data intact on the failure path so the helper can recycle
> > > the buffer; it clears the pointer afterward. On success, clear the
> > > pointer only after the skb has taken ownership of the buffer.
> > > 
> > > Observed on a real machine. Patch not yet tested on a real machine.
> > 
> > Hi Frederick,
> > what stopped you from testing?
> > 
> 
> This have been backported to CF kernels and is currently rolling to
> production.  I guess at the time of writing this was true.

Indeed. I submitted the patch to ML & internal at the same time given
the triviality of it. I have it on both 7.3 & 6.18 builds and am working
on roll-out.

Best,
Fred

