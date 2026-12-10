Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935432;
	b=RiTiHjW2ZcYV4U1Nya8+lH9QVzoMxFQjfVXTQ7tB0Z8lggl1668r9N/0hjANapecgWwk
	 /WCkn+ByMgi5oMaJigcdiNDCvzMGeZwBR9uLxurloGCQL2+dW1g9fIJ9qM0JVMxzHuNnQ
	 hzkHvCVkPK8Xkvbbmptbb0T/juted+pP6rRVMsBImPg8LyJFUPDXaK6ejYLQh1TnPDGC8
	 fKMm91jjmer2mUwigAd0E7eLnNi6WgC/JCKN97rvHi4qiLFvRGUuqS3rY0sZ3W/kMNl0c
	 sq1WG+d/DaSlqPcF1doBG7prO7VTKf+QT0HKyGIwI4cJJvuFLib2GiZR6oU1IYBKkNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aEdw2bHte+zo8qpUBjN4ZudKN6idTbTgEx4qsaDfVOM=;
	b=SQN2+r8oPsPBwKfxigr8Em1NeOV9oOApiiZ+K+DLdzqBy0rj8myEmr5ASJOj2iekdgOx
	 C0u7/5J1Hhzzhwu97Zghw8MK3ZUPwUN49J3ndZ8QRjIznyp8P0qmA8nW+Th+0qfByefb7
	 BGAq/xRhRyHlxVGOktvEKg3TqwFompGMHFbSs6+TMe7dRhe7QE586bJY1Kp8nb7nnliX1
	 QaagU86De89ZTUkopt5zufLHlZKlN6B+iRqA3IAsPzcVfl4uWLiQu0Ga7d/TKJ8ySLUsX
	 GNmmaaa3kPew80VA4Gq7kCxuWkQhX5cdzXJzzQ/zQMxDdaVrOTRIIEjHWdO4L7Ooz9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhXFMmxV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1451E606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EhXFMmxV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D269A1F0092B;
	Thu, 10 Dec 2026 20:43:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935431;
	bh=aEdw2bHte+zo8qpUBjN4ZudKN6idTbTgEx4qsaDfVOM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EhXFMmxVuoH/hI4ZiwV3tgvrCv1dNkhVjeevEQjjp62E8Z7JsN9DJplXHJVmsjbnZ
	 Q70L2TOg4SEkjR3Hlqn6gYygoIHoYO+umnxPzNHR4MR59v0cjDw8xOjylp6oJtWTtj
	 hMXyaUu8AnlZY9XGHiGx4CjMrgjxTuQ4YwbQ1fxm7afvG5uIXqR2wpbqYiIgRDoENj
	 IwSGxKKJnfQeI7siVyQXJBuaqXJk8c5UfZYAwAxKjGrRInTPaJaB94pGWWozU6262b
	 XPiwXkytau7P5zEv/wRXYgBKwMqPaqdbv5zPO2emFn0BMzdodiJ2TQZgZYakY40yA1
	 9hvDeZZwMGSPA==
Message-ID: <sashiko-outbox-262047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS
 hash fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Zahka" <daniel.zahka@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
 <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 20:43:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
  hash type
--

commit cec39f85f8ddcce3d62b5a1f1756fe1bd66d8f1b
Author: Dimitri Daskalakis <daskald@meta.com>

eth: mpnic: support configuring the RSS hash fields

This commit implements the get_rxfh_fields and set_rxfh_fields ethtool
callbacks for mpnic so users can configure RSS hash fields per flow type,
including IPv6 flow label hashing.

> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/et=
hernet/meta/mpnic/mpnic_rpc.c
> index 40b071ccb259c..b28855077f891 100644
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
>  		en |=3D MPNIC_RSS_ENA_L4_SRC;
>  	if (flow_hash & RXH_L4_B_2_3)
>  		en |=3D MPNIC_RSS_ENA_L4_DST;
> +	if (flow_hash & RXH_IP6_FL)
> +		en |=3D MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
> =20
>  	return en;
>  }

[Severity: Medium]
Does mpnic_rss_write() need to update its l4_fields check now that
RXH_IP6_FL and RXH_L2DA can be enabled alongside the 4-tuple?

drivers/net/ethernet/meta/mpnic/mpnic_rpc.c:mpnic_rss_write() {
	...
	if (flow_hash =3D=3D l4_fields)
		l4_mask |=3D mpnic_l4_pkt_types[i];
	...
}

When a user enables IPv6 flow label hashing on top of the default 4-tuple
(for example with ethtool -N <dev> rx-flow-hash tcp6 sdfnl), flow_hash no
longer equals l4_fields and the TCP/UDP packet-type bits are cleared from
mpn->rss_l4_hash_mask.

mpnic_rx_hash() then passes PKT_HASH_TYPE_NONE to skb_set_hash(), leaving
skb->l4_hash and skb->sw_hash both zero, so skb_get_hash() discards the
hardware hash and dissects every packet in software even though the
software hash path also treats flow labels as L4 hashes.

Checking (flow_hash & l4_fields) =3D=3D l4_fields instead would keep
PKT_HASH_TYPE_L4 when all 4-tuple fields are enabled while still clearing
it when IP addresses or L4 ports are omitted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-mpnic-rss-=
v1-0-76f5baa71327@gmail.com?part=3D4
