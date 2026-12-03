Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299541;
	b=Ayng64rpKnYRSiyN7qkkfQ+cKwQ9MWN6iXfDjPLHxDusyXrKbSWigxQ4X4oFjVfw3gMF
	 zfCBd4/KUuXiJ15z5CYL4bdwUPcnfxVfOMmsoh5WcRyOZiBqPXDAzwnaWVuP3ghc5fJJg
	 jizuY2ow+sNxI539CT8Ake4BG3sHdvZ7pTm5RQ0wGmJc7p0eNX7oSK1EdoXpaMAOOBdrn
	 df63m6Tq5s/t/ItUCx9zZVvN4ixz0sfbEuv8BrkIkj+HLwepvOI5Il3AFzkPLQjOfoi/X
	 sZCV6zWgKMu837J1A0NJAMf5kTd4f041dSl1NKV2o15SeCg3J+Tf/3LCs3dqmaFBX1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QR4nnYMYWj31wBSB34r4nob6vDGvg78oP9qiy6EULDY=;
	b=tJoeTsQQwOudukZ30P1yWqi4fjxmTzeTcD9ZAQWmY7HqxH5HL4dsjlDwfCSjAxsR+Y7C
	 HPXBLIEgXMA1QOPO/0zvMmY02NK861i5CDbUAdey9o1VQG6vT+8o4I0JXmkJdILVBQCgP
	 IPkZcI7MhzK/iy5QLoSv1dg5l7VFXzcjirbO22EXp8U+nJde98Tq24ee4Sr3OdX9ajLzl
	 4WDF3honBk3XH4QVvy0SyD3ZeEj45wM9at4gyvB/kEFOH5/b+vtHDGJ2DP6tfVxHZY3jB
	 MD9s8WRDt1a/mmXazd1qMFl+/wUJf3kiJEig/WVDMTIDrzOMn4PAz8pibatiqEyCAzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+gtGVym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550716079CF5;
	Thu,  3 Dec 2026 12:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+gtGVym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB3B81F00923;
	Thu,  3 Dec 2026 12:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299541;
	bh=QR4nnYMYWj31wBSB34r4nob6vDGvg78oP9qiy6EULDY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=J+gtGVymVWMCckQUSQvaM6xveyRemeJDvCWrWL041wbP7PgTashKFWCTIrLV7SWRh
	 JZKgGd/8o2tZvEsD/Qhb1yKySO2v0H0fniTY2vN9n97zHBPVwvoGKyO/vbBmma+Z4z
	 GRhWRJpKJyt+sPB9t1FcxJ9jINQErRMUnbpyNnuu6ohnirMWTWcFf/+tKflar51wWr
	 K0Opl+oltjqqujRCKPFctw30xn78Hg9zelZTdKmImdFHAqCPDFT6q2AccGLkksFiGT
	 7QqYcno+91Ikkt1CDNCz+Oo7St7HbdYB97olBlN7qNIRh3DVXAv63epiIjOtg+AlfL
	 Dtz5LTo9LIeqQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Jason Xing <kerneljasonxing@gmail.com>, willemb@google.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, Jason Xing
 <kerneljasonxing@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum
 offload
In-Reply-To: <20261201075731.36746-3-kerneljasonxing@gmail.com>
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
 <20261201075731.36746-3-kerneljasonxing@gmail.com>
Date: Thu, 03 Dec 2026 13:05:37 +0100
Message-ID: <871p7y36y6.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Jason Xing <kerneljasonxing@gmail.com> writes:

> An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> ip_summed are set.
>
> However skb->protocol stays 0, the offload never actually reaches
> the hardware and checksum ends up being computed in software:
> 1. harmonize_features() strips the checksum features on devices.
> 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ice.
>
> The frame layout comes from user space, and request.csum_start is
> already the offset of the L4 header from the start of the frame. It is
> checked against the L3 header length found in the frame, and the L4
> protocol has to be TCP or UDP with a matching csum_offset, so the
> transport header is known exactly.
>
> Only the L2 length has to be found, by parsing the Ethernet header and,
> when present, the VLAN tag stack. skb_header_pointer() is used for that,
> so it works for frames whose data is not in the linear part of the skb.
>
> skb->protocol is set to the outer ethertype, as the rest of the stack does
> for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> keep seeing the tags. can_checksum_protocol() and the drivers get the L3
> type through vlan_get_protocol(). The mac header is anchored by the
> previous commit ("net: reset the mac header in __dev_direct_xmit()").
>
> A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> IPv6, whose csum_start does not match the L3 header length, or whose L4
> protocol and csum_offset disagree is left untouched, so
> validate_xmit_skb() keeps deciding between hardware offload and software
> checksum as before.
>
> The patch is based on Maciej suggestion: 1) do not rely on mac header that
> probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags to
> inspect the accurate location of each field that existing drivers
> possibly use.
>
> [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
>
> Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload suppo=
rt")
> Cc: stable@vger.kernel.org # depends on "net: reset the mac header in __d=
ev_direct_xmit()"
> Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>

Thanks, Jason! The skb path is... tricky. :-)

Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
