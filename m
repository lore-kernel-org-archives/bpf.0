Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913216;
	b=reobREae00UYj4Yr3fgzpzx0fAnmq7kAZHIiOVu/U9OvSeVLICEMu+abJTaxUdfVv1iV
	 34b7WvjN2KDGhrpdYbADEpqjm7v+prshKAdSJ1vpBFOV1vW0Bb/6kAZ+5zar4c8tiSXUw
	 uqjaIF0F4q7leK1aJTOKeOuUIouooK1WgefXCS8sZkxV+7bYFeFMpBF9HWYtNkH7tTUxQ
	 wkMgvlpZCv6LPoOLzdlhRLogrq+L0fuJd87kv4o3jmShutxAoR1laTKXE/wflBE+C6YVf
	 5lSSwad4pN4/ilulx6p9h97OK/DWed3RCA7sh3kkx1/zckMQnt6XlE1FUjts6N5wVtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XhnowguCIwK2FuofSnxg+uQwcc74KHA7ayd8EAzU+Ng=;
	b=Y8BwzJnRW6VT2Z16ilXkVDqrFL2Qt+lmqgQHmchJrlnGD4VOB1bGGvIrZU9brqqbWoNN
	 R4+pUg5h4qiDilQUSJaJ7lbxpXZa8EgMVDyvuGi1uHIHvJzRML877Zj1C2ZwU0I+JmVh8
	 F3Ewndn7G74grb/541BgZa9GcmF73U3hyBY2AW6opMI3XU3oyHkum6ksByttHEmmAWQym
	 lApW7nZBR0ayrdzxzy9YBB4bGqsW+Mg39vcloJV1o1oEpH4nsHMYIOLD+OpkVPibQFUKx
	 D5uxhnW8sPoRvNExcycMYMjRVfBAYA7Y8dHp6nhT91JsU7QhEPZaRgf7eYTUOq6sLtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj8CUM3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982D5606A331
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hj8CUM3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A1981F0092B;
	Thu, 10 Dec 2026 14:33:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913216;
	bh=XhnowguCIwK2FuofSnxg+uQwcc74KHA7ayd8EAzU+Ng=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hj8CUM3VYYNRaOZoEHzVPcXL/Qwwkpf53xqDED8tCfyFyY/r3S5Se4G34mhs1GdBc
	 0nUna2QhiEJGpJK4v7AOT4tEFWHMmuU0RAcb7BQQ7iMFA86pVAaLQq33QzzKeBLfEQ
	 do0EzE3kNrPBt1cLGEemBCqBpWPty17HL1tuXlvCJAjK3mXdB0a3V53NdJDvJ/Syin
	 Hw4enA715gI0Af0pKWgdHHIT2TSEKOR9uofu3TZqpkAQsrlCFtBXhZyDsr/VvGfY+d
	 Uiosw2B4mI5G0UIdEn6hh1XM6UJFP/A2ksbeqUEwnOLL/rLMyQ5GpXRC8znUPi7hSx
	 KOpKfgyMQ/d2Q==
Message-ID: <sashiko-outbox-261299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 10/10] ice: fix unsigned stat widths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petr Oros" <poros@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, bpf@vger.kernel.org
In-Reply-To: <20261209143152.1367868-11-poros@redhat.com>
References: <20261209143152.1367868-1-poros@redhat.com>
 <20261209143152.1367868-11-poros@redhat.com>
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
Date: Thu, 10 Dec 2026 14:33:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ice: unlocked u64 stat widening risks 32-bit tearing in struct
  ice_vsi
--

commit b74011daec969189594e6cac3a2c1ea1768e23d4
Author: Petr Oros <poros@redhat.com>

ice: fix unsigned stat widths

This commit widens tx_restart, tx_busy, rx_buf_failed, and rx_page_failed
in struct ice_vsi from u32 to u64 to prevent 32-bit truncation of the
summed per-ring counters.

> diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/=
intel/ice/ice.h
> index 432da05c48c08..a14e290ef27af 100644
> --- a/drivers/net/ethernet/intel/ice/ice.h
> +++ b/drivers/net/ethernet/intel/ice/ice.h
> @@ -345,10 +345,10 @@ struct ice_vsi {
>  	u64 tx_linearize;
>  	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
>  	unsigned int current_netdev_flags;
> -	u32 tx_restart;
> -	u32 tx_busy;
> -	u32 rx_buf_failed;
> -	u32 rx_page_failed;
> +	u64 tx_restart;
> +	u64 tx_busy;
> +	u64 rx_buf_failed;
> +	u64 rx_page_failed;

[Severity: Low]
Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to
plain u64 cause torn 64-bit reads on 32-bit architectures?

CONFIG_ICE does not depend on 64BIT, so 64-bit accesses split into two
32-bit operations on 32-bit systems.  Because ICE_VSI_STAT() records
sizeof_field(), __ice_get_ethtool_stats() now reads these fields with
plain *(u64 *) loads under rtnl_lock, racing with ice_get_stats64():

CPU0                                CPU1
ice_get_stats64()                   __ice_get_ethtool_stats()
  ice_update_vsi_ring_stats()         ...
    vsi->tx_busy =3D ...                  *(u64 *)p  <-- torn 64-bit read

Across a 2^32 rollover, ethtool -S can return a bogus counter value off
by 2^32.  Protecting these counters with u64_stats_sync would prevent
tearing on 32-bit kernels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143152.1367=
868-1-poros@redhat.com?part=3D10
