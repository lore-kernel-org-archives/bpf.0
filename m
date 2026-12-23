Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992034;
	b=FWcmweqSfEvh9fkjwYtfHdbbvXkaScNkdm73HK7JeyI+AZOf+I/rVmdWX09ZbclpzixR
	 nA4MY77gaak5RpqwFdL+/N0+R6E/k2DJBoWIGdzE4lPxZH+5zs/2n16CljXe6TZ4G63UH
	 rFJmDWZTaTA+bDDJ6lHBhX7FABVOVdEnWsuqGw3rJ+25cUY0ebLepR53rX4hseXV6gh7o
	 upJNtAsEgJ28W7Qorqs02GBfTlPljlPlt+e0AtLoLjpvAPW/3RqWI0E5OaQnLC9BzSHE5
	 WylsJKDEYM+0HWq8G0Awxodrse9FqU3tbRGp4RSvICKVXBkhM5p9K3KIOxMKK60wftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
	b=Kkgn3cMlIXGkoKR/5rAtLu54Blrw0bmKP6QUVbYlDmf1JR234ChNbprpaQczom0fcI2N
	 RXcRyrl7cQChF0OWfonFwziyeUIlXmHYrACq50fHeabxipUexRJzIUp/SUw2GYdoVU/01
	 D48v7iDS86trkGvDibLWyc/ldAUvuQX+tFWemvPqXP0181RMUF6PI4xN9aFjTYN/qH2FX
	 xniBXgIn6aQkeimSgNqdnIKGc2uku8EvRTeQlBY3GRLslqSMrF9zF3TWN1WBW02NERo8D
	 5JvpiN9DmRXmFUVT35rWuDu/CRbpvFOhqlVL7n8lDyUSWpu78H6fsSdYa0Gmx1/WQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=t0.technology;
	spf=pass smtp.mailfrom=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PUKJrCdx;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB24606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 02:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=t0.technology
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t0.technology
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=PUKJrCdx
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b271e573adso666764b3a.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 18:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797992033; x=1798596833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
        b=PUKJrCdxJTjHB3dLlZSy1yXhPZd5Nh1JBOejXLpQu2BxO6ZZKfSOcRfVuOcosTd7cJ
         FuhsY2zN2ht9bucKs5/Raa+luURRRk0uTqp73dmvf+Ly2vFxetcCTxjHqznWLReiFg7w
         OgAIZUvP5jIUxpUPGQeYGbvZaKLMiIX2vUs8ffE2ZQlxKAmdDdMj2OYO8tZ6xbfqy0sK
         CnwG20oA2ZeX65Zqn/xvxT8V9JQCuXM3/wzvRjdtq2fltAUjTnMuT3L4fDsrGzHYO4et
         L3+MIHsbZ26CdmBPTXPvEXJjPvPZTSvPpsxuBlKVyK/4xpVpsy+OT3Z67McPw0f2iuSe
         s5ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797992033; x=1798596833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/vJI8BiHjQEPhCL6G7MXoLeHdt6HfX47RsJiIdAaXc=;
        b=DPcNh9/Akmmm1+1avj1UPxHZNF/sYnexX8Bcz/dPZyP+xduQcP2stZDDeDBz7u6XTv
         5ErJISBpBrdYxktfp5DfrJBPm+PN4D/Z2CBnTI9IUILkMhTID5WbW3Nfyt7/jUGW1yzl
         W6iwbgPKHeFKpeuTUeb12XOXDpQc1fzyewBfIXwGelPy7CB7zh5N+ndNRARjbQOKvhj/
         yxXkjo2/bMv1kASmkjprlBEdoCqxkdIljHwn92BHVIzjKbc1SS8qHZPvo4kbGw9OO82w
         hM56NS+2V7CJjcRHxUBxF1hS+aSE2v/qWH80QfDVZh9g81Dh7vxQeRmGUN0n8ntItbRB
         g6aw==
X-Forwarded-Encrypted: i=1; AL+hErHe/4fHh/2vnciOHR8mQpPHJacveyAvRCKWOZd+OUFHf8GO/WEGif7nWkFbhjB+soqvHaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSErwUMY25JOFZDEYRByQ5g5STjVndiINK2Ol6+nPpq7LF0eqC
	DFeX3LueD+cHSv0Orc/ob2SkN+IdQtaOQPrCUyJ+0xJOkhUaUTSur+Q8KkEv424za3Q=
X-Gm-Gg: AZFdTZelT/XUOPLyx1Bbf0QgOQZizJ2fT3A3EyvMeCfatm2Y5eilDKRaQIcNWCdQCo4
	jo/ccOBllIOyKa9MFs4IFEwllAOURCSAfaM/jWs9W1QrO7Rl1tVEpOLh0mp2skLiQb9VXZGdFwC
	4Gxy9v+CdYphjHoPOTuNAPLYQVCLcQVV1Z2xb95j0oqZX1jF0myrOcT7YvhcR/qQ3MyCcIW95GH
	IadxgnvFnJ2XOkLeoDgY/HVw6nQowOV1itNhn2CIIFPokCXCtnbj6uCEcf90Hu56w66plOnw10P
	W/qRhBtkFNNI7Gkc6TlsDVF4i4LeTEZdrnnSmynUVWkndvzO3i2tMCuTdwiEmiFIrHEv6PCOoWW
	SOT7UDb4y2faWZkUkJTAubsKx+c4vES5bLgMiZb3d5o0GL24ZStUSZIxiOH6iPxCk+eXGFbq6kR
	ahmNEApJ7HDrcfv5AAzEZjVdaL1EPWnFNaLev/VIRSss5tiGrRT8P2jlnpNJ8sNSnX5K3akpLP+
	ZD4pLyaE3FWf+TzSfZ/Y24LCsEPFVDg0Dczet1w6EtQdBE1N+dUPfrGIXpYvhEF1RDXICt4F2Lt
	n2B2kjVbOx4yv78xiOVthGvKZXcS/KAWjbugxjj1VxBk7wLd/yxwle1FSGSTSA==
X-Received: by 2002:a17:90b:3c46:b0:3bb:bda3:b33 with SMTP id 98e67ed59e1d1-3bbc4060688mr2781811a91.46.1797992032725;
        Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Received: from [192.168.0.226] ([142.179.127.166])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm267633a91.3.2026.12.22.18.13.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 18:13:52 -0800 (PST)
Message-ID: <155824e5-b740-4fe2-8c5c-bfbfad970405@t0.technology>
Date: Tue, 22 Dec 2026 19:12:26 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: xsk: fix leak of the Rx buffer array
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Michal Kubiak <michal.kubiak@intel.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>
References: <20261216231711.8020-2-gsmecher@t0.technology>
 <ayr8goQim7bviVN8@boxer>
Content-Language: en-US
From: Graeme Smecher <gsmecher@t0.technology>
In-Reply-To: <ayr8goQim7bviVN8@boxer>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Maciej,

On 2026-12-22 15:41, Maciej Fijalkowski wrote:
> On Wed, Dec 16, 2026 at 04:17:12PM -0700, Graeme Smecher wrote:
> Thanks for catching this. The fix is correct, but I would rather remove
> ice_realloc_rx_xdp_bufs() than fixing it. We have a good clean-up
> opportunity here.
> 
> It is a leftover from before the page pool conversion. Back then,
> ice_setup_rx_ring() allocated the rx_buf array and ice_free_rx_ring()
> freed it, so the zero-copy array had to be swapped in and out when a pool
> was attached or detached; see:
> 
> 617f3e1b588c ("ice: xsk: allocate separate memory for XDP SW ring") and
> 7e753eb675f0 ("ice: Fix DMA mappings leak").
> 
> Since 93f53db9f9dc, rx_fqes, which shares a union with xdp_buf, is created
> in ice_vsi_cfg_rxq() and destroyed in ice_clean_rx_ring(), so there is
> nothing left to swap with. xdp_buf can simply have the same lifetime:
> allocate it in the XSK branch of ice_vsi_cfg_rxq() and free it in
> ice_xsk_clean_rx_ring(). When the queue pair is running,
> ice_xsk_pool_setup() reconfigures it through ice_qp_dis()/ice_qp_ena()
> anyway, so it does not need to touch the array at all.
> 
> Something like below.

I agree this is cleaner - it worked on my e810 (including kmemleak). I 
can send out a v2 tomorrow, but really, this is your code and it seems 
more accurate for you to take it over (with a Tested-By or Reported-By 
if you like).

thanks,
Graeme
