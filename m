Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759088;
	b=y74YsW0ocHtXyQGDzUZIrhN/54x9ZMZdFa6kjOcTNIlOpsCF/QX/uIYAS3oPRbEZKrdJ
	 9fqkxFsnz4AjZgsyZJD2dGiDB5hjyppewKWQ4q9+QA73rK5N4IY/r9YyNN8nGfBBTEOEC
	 J+7fra2j7br6TE9sImw6Gm7jdcNOK+fKdCtn3DVkOKENxxR5dOQlmVCTt2BAuE/DJnlNA
	 FZoNhdgk3Jn5WPNPDZd3ptOtfgX38jGlKq7IupXc0AncY6Gbrk+AStZSWI9yfwZHIi1tC
	 vLtKFxEx0MvpIIWzMKC1E/BCio2/mAdOgo6BNcgOeFmI3tI3w3YSfc/72BWY8sY6MXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759088;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
	b=q2G5WR6zwFbeeMHEx/fc5UAlImqPvbDaCoR8MOo+74T24x9+b9O7YND2kxuB/TMdb15i
	 IoiyGBqWBZO/k5AcbRqJ3MmkrTx20JNTFdIEEYRn7oZg3vJD9tDjeqA+msOUQWmv5Bxb8
	 gQeh/JWb3IKF9/TA7ZIcuEOHdeBpM0nWZZXcLzK+aoCbFlIOcyobIBIBvTesulD0eAUhP
	 0KeIStOzbyfR6xOucSkNFRiiknLTvmp+XgTNKQu85XAXRXUNywy6Aorb/WclCkwtkiRwr
	 Ea1vAODr3i+kxWTUlrvaZtx9obWFEE3bWkcbVx1fj2Te6z7BbchUhN8DC1yfReI5HUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rr3IpB5E;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NBBpK3ec;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58312606A31A
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 09:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58312606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Rr3IpB5E;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NBBpK3ec
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797759086;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
	b=Rr3IpB5EwZyuN6Bzd/f8IBz/7/oeLIW4mv40TKirB0XuwUASYmIJUgMXcjvLOabt2TYI5i
	65EBjvs15aK7hhL4KSrbK0nXHwQsHVM6kDjhJgbJPp3sF+nuOrYHuNJWToC5bCh3Ttn7n3
	RvAAfrn1b1RLOWO8bsmLqEEl0vhfy8U=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-351-TyHMdznrOz-0rPop0KcJPA-1; Sun, 20 Dec 2026 09:31:24 +0000
X-MC-Unique: TyHMdznrOz-0rPop0KcJPA-1
X-Mimecast-MFC-AGG-ID: TyHMdznrOz-0rPop0KcJPA_1797759083
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bd7eb04b46so22946585e9.0
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797759083; x=1798363883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
        b=NBBpK3ec1Nc66+j4PQ3JSEgovDUaCtVCAURe0vufWM2CnyotlmgLdNpoO+rfaaVuEv
         cy5W2KjHJlymmLVKYfpHzjVOrcCfTf8l2z7Un+iMQJLuTJ8zbqeqzGfPPsn3oPltXurF
         AS6hhyA3MvBMW2SjgnBzp0rhDN/jW4wtxkBfsRJkjSk5/fqacU/yIg/aQXNyR3Ifr/CJ
         LO2rocGODy5B22639SEFkLyfI69rdyZ5kCER2p6KpAiYjj9WtmHxwbeu958qqSV2SbRY
         bBXlJSYCJINRa1yLGRLlSVn0SOpVuuH4d6TH31C/3KPyesUR5oYlSF8bpJNS/xjqvsB5
         Qpfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797759083; x=1798363883;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tVNnzm3tsOgL9a1BmYPrfB6mc92Xa1UR9KSCawAvbc0=;
        b=CXCo5bGMtu+VBJwOgoI+wdTYRsudpFvJKHjiS+8HkkCXogbAkU9YvKJINxpRbxhUsV
         N3H79ZM/neverCcvWHfulQI0t4PzuDfoIELOKw+TEJQUIQXU2mUWjRzxlG0XBHG/SrnP
         rpif1WrXvmS+QXWoqEDvYa/8m0Ie2+dJK25fjTbgyeNJbYmfVKopurP58w/+E01B6ZR1
         bQhnRk+eCFV3GLTWailFEDeHQKvh+UYyxjMiGTFX3mW7tZ++Vm3gUWyXNQ7d6sl4c1F3
         +xHMhLCkGeDgv1wa6o0osNJN2jmoexVNXDOmEnzptAx8Ytntk/G4DtxBiHf00snHukCh
         tLIw==
X-Forwarded-Encrypted: i=1; AL+hErG2REyyBHu9P/poH9c8JWMhvCroEGjBZIPy+tQdFRi5Ilj1kUZ4Wj8XXlTn4v/rkw8mhpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkM1OojX+EaQtr3/J7syHSSUh5bEjBHW39wQ/37FKMTdsr0Vhb
	MCbUrvBLItK0FyUMV4H6etBirnHi2GLF2edsVcJjW8e8yFFmEoSwp/udW21zvYdIhmJzxtCLT0C
	UkA0PjISKI5IFx4xjxlFQu6leEwTXe7BzxdgRK4pMLY6vx7XBMmBgyg==
X-Gm-Gg: AZFdTZepGRUd4BnaPIxAX+Pl/m+iLNvn5Nm7mnAdUPlscfMKEeqEpoheTrZPPilu19x
	HQgstwTxqHDIP/C4+lEZxq86TuUddIKm20R4rMu3B7baaRT1iKZOzRoL+hfQ+CmFKDCH2dlordv
	TQlrLK4wxlYVqmgGY8U9enjNJOm+BwJxEmV8zHsiwHk0RLqqjZH485zC3BlzuwDJJBQlxo+++44
	I1gudISRnWf8Uwu/SeLPROz8A05CUJZCdZk08wAuo7l0cNma0Ab7kmt5P1Mwl4wivl5bwaxlTUG
	+hbywvgE5OebVZuki2kwcCylP2faBa0HoclQ7WxFstxFAPbvYFA/D1QXIPjrBbtgAc7HkQuVLT6
	erouuqUmZO87jxsiQlUCUQh7zzaRrFuUcgXVJ0G7rStnnwnhH9Ueqk2PLhyMitOYxS3/HQzP9hU
	zKU1TUBlmgCA5eKdLfV1Qn3bPwtowMrzGeI3JlmeTxUgwmGMYMEdHTnXg=
X-Received: by 2002:a05:600c:83c6:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdb28a964fmr66733585e9.22.1797759083231;
        Sun, 20 Dec 2026 01:31:23 -0800 (PST)
X-Received: by 2002:a05:600c:83c6:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdb28a964fmr66733325e9.22.1797759082839;
        Sun, 20 Dec 2026 01:31:22 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm127335385e9.11.2026.12.20.01.31.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 01:31:22 -0800 (PST)
Message-ID: <5d0bfb45-b55f-4bc0-a2c2-85332f471abd@redhat.com>
Date: Sun, 20 Dec 2026 10:31:21 +0100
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
Subject: Re: [PATCH net-next v3 5/8] xsk: group the Rx read-mostly members of
 xsk_buff_pool
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 bjorn@kernel.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org
References: <20261218021645.7963-1-kerneljasonxing@gmail.com>
 <20261218021645.7963-6-kerneljasonxing@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261218021645.7963-6-kerneljasonxing@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/18/26 03:16, Jason Xing wrote:
> Collect the members that only the Rx path reads into a xsk_pool_read_rx
> group:
> 
>    - fq, heads, chunk_mask and chunk_shift are read by xp_alloc() and
>      xp_alloc_batch() for every buffer handed to the driver, chunk_mask
>      through xp_aligned_extract_addr(),
>    - headroom is read by the same allocation path, by xp_get_handle()
>      for every received buffer and by __xsk_pool_get_rx_frame_size()
>      in xsk_rcv_check(),
>    - frame_len is read by xp_dma_sync_for_cpu() and
>      xp_dma_sync_for_device().
> 
> All of them are set up by xp_create_and_assign_umem() or
> xp_assign_dev() on bind and never written afterwards.
> 
> Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
> Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
> Reviewed-by: Björn Töpel <bjorn@kernel.org>
> ---
>   include/net/xsk_buff_pool.h | 17 +++++++++++------
>   net/xdp/xsk.c               |  9 +++++++++
>   2 files changed, 20 insertions(+), 6 deletions(-)
> 
> diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
> index 0c8a5b9eb89f..2d1b39203932 100644
> --- a/include/net/xsk_buff_pool.h
> +++ b/include/net/xsk_buff_pool.h
> @@ -82,18 +82,23 @@ struct xsk_buff_pool {
>   	struct list_head xsk_tx_list;
>   	__cacheline_group_end(xsk_pool_read_tx);
>   
> +	/* RX read-mostly hotpath cache lines */
> +	__cacheline_group_begin(xsk_pool_read_rx);
>   	struct xsk_queue *fq;
> -	/* Protects generic receive in shared and non-shared umem mode. */
> -	spinlock_t rx_lock;
> -	struct list_head free_list;
> -	struct list_head xskb_list;
>   	struct xdp_buff_xsk *heads;
>   	u64 chunk_mask;
> -	u32 free_list_cnt;
> -	u32 free_heads_cnt;
>   	u32 headroom;
>   	u32 chunk_shift;
>   	u32 frame_len;
> +	__cacheline_group_end(xsk_pool_read_rx);

Since xsk_pool_read_rx and xsk_pool_read_tx are not aligned, the more
efficient layout should be:

__cacheline_group_begin_aligned(xsk_pool_read_rx)
__cacheline_group_begin(xsk_pool_read_rxtx)
__cacheline_group_begin(xsk_pool_read_tx)

Also it could be possibly useful to add an xsk_buff_pool file under
Documentation/networking/net_cachelines/, possibly LLMs could more
easily/strongly validated the assumptions.

/P
