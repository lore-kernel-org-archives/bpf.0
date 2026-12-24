Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798153775;
	b=mz5N4c+n9XOEGd3/xnU6NDzPxnzEeSwE0tRhmZP0teeMRCNheoqFlMy5YDqAOHntNE83
	 +SpTobcIBKf1xFEI0uAmhcoEMAngl1fo2Pu+Hb1a2nqD1FCv9+c7VmGwaNJKwzS1GTv3R
	 DgaAOuJQ97+NFs3FYQDQLzkwCptD4WwjVv33we7T745gH9XipHEjZnI8fjtgb/0qzhJiG
	 5KsoIbJoSpPIt2YgUM6qrgnVvWYEPDMsSd+wvvUYjsEEIYy9xrFsqkulL/GfNNNKbTGPC
	 i0HS9eUTSR7PB0dZlUGiFeATJCZasgOvKdmxp/zA/YNfKB2v+pR/XldpgSH7M5Zn++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153775;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=JnwEyXYbxzvVYUoV/eCqXe3lrpBZ35oVDEwlIebqMOA9SRluBRKLtYnd5+8I8N9mOWCu
	 DXML4BiUZots2A63Y14FO4Qd0eHS8YkeujYa+0CQTax9UjTv+Zm4A4a1P58rjJ6+Avt0k
	 QppxO6bdpzoL9icGYh2/L+jav7snmmq/u0wjtzJZYxQ/WW10iBNmR46zEed3QoP6SV+6F
	 BW3pnG74SL8sj4TOV10zYoEJioa/2dt5sZK1AjFO+bwP7FLupX7dNTVFXP/nG5BBCAOoV
	 JhpUqrTjaeFRtp7ObpFaV9jD4PEh6kz03DblkWaCssARavLeBGJOkwnUUqMHO31TE/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7yV5pxn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g9IQ59bK;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BC8606A31F
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 23:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3BC8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U7yV5pxn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g9IQ59bK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798153773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
	b=U7yV5pxn+RFIMUFC0YVOgCTQVp4DcgC0Yp5FoLNXiyv6Bul8I0BpDDkEgkhgsXu4kdEK7u
	SL9pLjeo00Fz75zYECQiOA5ZAN6yAxf6KjxiGnQOgJcIBP4Rix8DDSBGdi+VtP74+/MleU
	3t4Xj+vXf6HNVTxjo4pg3fRHTaew5hM=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-5C_F-yqRPn6bOo3O7LvWCg-1; Thu, 24 Dec 2026 23:09:31 +0000
X-MC-Unique: 5C_F-yqRPn6bOo3O7LvWCg-1
X-Mimecast-MFC-AGG-ID: 5C_F-yqRPn6bOo3O7LvWCg_1798153770
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eff229ccb0so2318734f8f.1
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 15:09:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798153770; x=1798758570; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
        b=g9IQ59bKjP1EluUOzoB3tNYnQ/5sHskJDVJV1uvXDcKfWt7W5mMwCUQn6vIpaplL7M
         pozCGar5MpzcLb/E8WqEymscmqnCvxUrDVvVoyxaMvrIjfW+2k+qzlg0bXH4ZcmQ5mIB
         LCHz/sv1m2c3dg5uN0cT/f8Fbdy65DD7tXdked1rF0Q8QvahUZvIydb8rWetrpgbornj
         7F/PMlV992tRxbsbvY3ggc/c0DTxiH4NZbCYHV9R8ltc9tAObib89g1B7DxFnTheQmhC
         D9tzSM3smzVTXMsg0gahwBis2Opj2Swc8e5ZqjLPHyHxKvX7+VHfpoVOJgHKbs9iWNJP
         NU3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798153770; x=1798758570;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dwJJFPVm7BpkXhLwIqCaXZywNZMG4DY3K99JTyjNFYg=;
        b=CjI163unFQJgNC735CeroYGz3bX/WzhOU4ahxNNpH+g6nAcmVZz/tpz0hqNzrnxc9F
         Rx+793Awh369dNH7Oppug8WSXDUbP2Bg+WhiwWZf4h0yLE6ltZvlxUXKU3tbWCSdywMW
         rB1dqn/z5yliG0k77Njx132JnrS+a7HyDInl4FvjnEZ/1BdQZTEPmudkekQsO8mwZtoJ
         zwTuel6DgRqX2ZKWj4cau6OZs+gN6bSTPhxQve6msAtKQ9BYxl06gdkpqAAJ2F0wGiTq
         nN6A55wU9ars03S2fl82z5b9VzuSdv3Ig0ndqMWoqNxxNUK6UsqHWcQ8fWl6cSvMddJu
         apoQ==
X-Forwarded-Encrypted: i=1; AL+hErGljva8dwtUKJlLmcUN1muJ4ga8v0g6WM7lGGCZtqT/I4NCpohwkVJK7GI9xIo+AghZeSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDaUEyst9BBaOd8fDeqWQuNhyfvfDKVFnINRB2IXgqWl8iQqj9
	33T7/R6sCBWrsyPT/FXitLHSj25TpzlHUbDpdZomWMzodITqO/bcstCuqaWU3R00Jp2pyjetzsC
	wmYAQnqBai1lU8Ml1iWLbP/P4kW+UBDumGpeMJWLER8VeoC8vDa+xyg==
X-Gm-Gg: AZFdTZcObZF98Z9Ij+4BWwMQqgE/fs5TO5uTiJ3t7WIW5QjUKYFUl4AFGQp6cGSiDyx
	5PItx3reeSq7E5HLiwWw+mTMqs93yzit7gbQJZPqDChlxkCOHKNP5qyiOcDEDm2vkTmKE7ShJXL
	/sUgoPdJoGduCrHy6G5iSMm9pQMU5t4DZhLTfPvIDvV/mRjjABul7HIlExwUnBWE2YKefHGyh4H
	HYey4IDu1L7CQOWr1hmQDo8/gr4yWtzE15wwnfY+jv75aBz/JfyWBctxpRtnUXqOkpM3BvLlcyp
	oXaDwaUmp3wuXonABnZOkz3kJo5u416hiDEoveDWM1GStVuE7Yg2/3be9APRIY+Skme/eObHR4r
	qDQSQyRQ1f71Pd8GUTSB2JNCHDBiM1lnJZmvT5Sl9ssF+QqI0354GsA==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365778f8f.48.1798153770402;
        Thu, 24 Dec 2026 15:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id ffacd0b85a97d-4f00e1d5c7cmr18365742f8f.48.1798153769954;
        Thu, 24 Dec 2026 15:09:29 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm14229574f8f.43.2026.12.24.15.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:09:28 -0800 (PST)
Date: Thu, 24 Dec 2026 18:09:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Steffen Trumtrar <s.trumtrar@pengutronix.de>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eric Dumazet <edumazet@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Simon Horman <horms@kernel.org>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Liang Chen <liangchen.linux@gmail.com>,
	Heng Qi <hengqi@linux.alibaba.com>, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, kvm@vger.kernel.org, kernel@pengutronix.de
Subject: Re: [PATCH net-next v5 2/9] virtio-net: zero the whole tx header
Message-ID: <20261224180632-mutt-send-email-mst@kernel.org>
References: <20261112-v6-7-topic-virtio-net-ptp-v5-0-7ab67b572f4f@pengutronix.de>
 <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>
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
In-Reply-To: <20261112-v6-7-topic-virtio-net-ptp-v5-2-7ab67b572f4f@pengutronix.de>

On Thu, Nov 12, 2026 at 12:19:34PM +0100, Steffen Trumtrar wrote:
> xmit_skb() builds the virtio-net header either in skb->cb or in the
> headroom in front of the packet. virtio_net_hdr_tnl_from_skb() only
> clears struct virtio_net_hdr (10 bytes) and, for tunnel GSO, the hash
> fields; num_buffers is cleared only with mergeable rx buffers. With a
> larger negotiated header the remaining bytes go to the device as they
> were in skb->cb or the headroom:
> 
>   - num_buffers with VIRTIO_F_VERSION_1 but without
>     VIRTIO_NET_F_MRG_RXBUF (header size 12),
>   - hash_value, hash_report and padding with
>     VIRTIO_NET_F_HASH_REPORT (header size 20),
>   - additionally outer_th_offset and inner_nh_offset for packets
>     without tunnel GSO if a UDP tunnel GSO feature was negotiated
>     (header size 24).
> 
> Clear the whole header before filling it in. This also covers
> num_buffers, so drop the separate assignment.
> 
> The helpers still clear struct virtio_net_hdr and, for tunnel GSO, the
> hash fields themselves; that is now redundant here, but they are
> shared with tun, tap, af_packet and the UML vector driver and stay as
> they are.
> 
> Signed-off-by: Steffen Trumtrar <s.trumtrar@pengutronix.de>


so why are other users of virtio_net_hdr_tnl_from_skb not affected?

> ---
>  drivers/net/virtio_net.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index dd2c41ef6fbe7..4c740b403ad1e 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3326,14 +3326,16 @@ static int xmit_skb(struct send_queue *sq, struct sk_buff *skb, bool orphan)
>  	else
>  		hdr = &skb_vnet_common_hdr(skb)->tnl_hdr;
>  
> +	/* Fields the helper below does not fill in must not carry stale
> +	 * skb->cb or headroom bytes to the device.
> +	 */
> +	memset(hdr, 0, hdr_len);
> +
>  	if (virtio_net_hdr_tnl_from_skb(skb, hdr, vi->tx_tnl,
>  					virtio_is_little_endian(vi->vdev), 0,
>  					false, feature_hdrlen))
>  		return -EPROTO;
>  
> -	if (vi->mergeable_rx_bufs)
> -		hdr->hash_hdr.hdr.num_buffers = 0;
> -
>  	sg_init_table(sq->sg, skb_shinfo(skb)->nr_frags + (can_push ? 1 : 2));
>  	if (can_push) {
>  		__skb_push(skb, hdr_len);
> 
> -- 
> 2.56.0
