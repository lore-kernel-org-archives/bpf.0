Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423061;
	b=xOaQ9Jh6/H9EmhCL5mIFPa7tStauB203k2+iFhhMmn7TOulb9WkcWdUEn4rrNTFH8T6j
	 CGnf0ckYVAUTWEBOT64kl1NfTu3cxCZ08/3ADcoSWoKJJq9PjUj48SyYCux7GyYGT/LAb
	 /aTigI1ZbItW57Hk72Po1d8s5Awfi08CsmvgpOdXtmdriIXu792yfkPiWMJOd2xlwOLzm
	 fKigXGqmqAoIxPjX4OqydrtGmlU7NEYCUMr1YXlYjISIr80XpMZ0hjea8ekjDgA2m0lZJ
	 FJgqWj5ePctAmQs722cFyyWd2Lz06LZmWxHd47Owvkw4l5O2zTG9tQmDg22zYiop13A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423061;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0XIgdDQBEZLMFpyQKdsKQwtj59tEVGiqZoHVu9BOjm4=;
	b=fwa0FEHYLR6yQrp7ohwUOCvcKLSYPKGNlcKQah6OCqMc9JA7ZtClE2Rmh9NbyS2IqisI
	 aTBoiyUr4Mm6EjQA3/O3mK59FI+CRr70ToTOxn1HnrOJXqO97SQbGbak6r6M/MTmTvirN
	 j6GLr5fq2IcsbhzEbMRCIy6BqrcYnwNKmZSJ61NixXgyKOMHXTss1AM5b3Td4yiknGrvl
	 9mfPkztqMIzeWsi/74Xaj4tqSfxI8illH3LdPel+5z8xjGl57cePV4LaZCpWZiEuRfdF/
	 y/HxTUfEtN2dnsjScqH4S0ICH/jOtQkx0cDtWcMTlYvtgjaYIXLbf5nbLTLlLEj6mQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzeMXnG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08D1C606A320
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HzeMXnG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544131F01565
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423060;
	bh=0XIgdDQBEZLMFpyQKdsKQwtj59tEVGiqZoHVu9BOjm4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HzeMXnG4ntkEeaedhe8sO0yOX+NOFnzeAj89GOXWzMD4s0tug0qIjIxAgOID49xYt
	 b7BHvu2Kdss48Tb7ZIJ+4Dmz7XZgbR3yGlXLngF/2XC1BSIIm9XvKXj4nBY9eiodv4
	 ZtvyjdZXD0MrF0WtSKPTgJcdHuoNDRn4JPNYj1tLMTF29zUuBFEMfj1yINw0x+MGY3
	 0pyMdv5rYnYxDpxei6nQ36HxYdelg47G66sieYT/dLcMrzoeq+LMJ31fayhl6DzDX6
	 yUFTE0H9Gj0PBacdSEXegz1b3j8xtICsPweWXg8PEXXtjFZ9s8b0QUZu7Vzy6mVc6N
	 6F05gME7ZtB/w==
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4932b13c4ccso1213996fac.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 04:11:00 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHmFaA9/Y3+Ro1Yyo1uG5aZp/Fk3m1+wp/nM/3JglV4a8/SmboEVR5jgqRioLAaXkHEcjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS8VydHmp3e3RaEjZ5b0ENPCdtJ2cHC2ShHj7mJOOP5xYJ46Qi
	Lm65zQTe3vK6ia95wL3K7H3SGxc/2VB0r71gUI+xexL63vi5mEViEBDO63fHJ+ZQrrKrU8PcgCA
	pPfL8ZSkNd3XU/Mh2YuNVzeskeD0eZBs=
X-Received: by 2002:a05:6870:6b03:b0:491:8695:3323 with SMTP id
 586e51a60fabf-50923211ccamr2232087fac.24.1797423059512; Wed, 16 Dec 2026
 04:10:59 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
In-Reply-To: <CORE-J9UK.v2.r0.20261205124820-1@mojatatu.com>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 13:10:48 +0100
X-Gmail-Original-Message-ID: <CAL4WiippA+6rp=ONDg8LTjzLV+puHBjQ=Pyh2JevpPy2mvSM1A@mail.gmail.com>
X-Gm-Features: Aa3M54qjYMW3dm9LmipNRJJcWSwVwu08qV063fFW_avQFlX7T7fFlXDryVLbyKM
Message-ID: <CAL4WiippA+6rp=ONDg8LTjzLV+puHBjQ=Pyh2JevpPy2mvSM1A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: neighbour: skip the stale dst lookup for
 a redirected skb
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, bpf@vger.kernel.org, 
	Alexei Starovoitov <ast@kernel.org>, Jiri Pirko <jiri@resnulli.us>, Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le sam. 5 d=C3=A9c. 2026 =C3=A0 18:51, Jamal Hadi Salim <jhs@mojatatu.com> =
a =C3=A9crit :
>
> Alexei Starovoitov suggested guarding the re-lookup in
> neigh_update_process_arp_queue() with the skb's device instead of changin=
g
> every producer that steers a packet to another device. This is that guard=
.
>
> The issue:
> neigh_update_process_arp_queue() re-looks the neighbour up from the skb's
> dst, because shapers, eql and sch_teql can output a packet through a
> different neigh object and it has to be reinjected at the top of the path=
.
> A packet steered to another device by bpf_redirect_neigh(), or by an nft
> "fwd ... device" rule, is parked on that device's neighbour while its dst
> is still the route that named the device it arrived on. The lookup return=
s
> the neighbour of that route, so the drained frame leaves the parking
> device with the arrived-on device's source address and that route's
> neighbour as the destination.
>
> The Fix:
> Skip the lookup when skb->dev is already neigh->dev; the parking neighbou=
r
> is the top-level one in that case and can reinject the packet itself. The
> condition never consults dst->dev: teql still takes the lookup because
> there skb->dev is the master, not the slave's neigh->dev.
>
> Some context:
> A route for one device is a normal thing to find on a frame that leaves
> another one; bpf_redirect() and mirred have always produced it, and the
> packet has to keep it for the xfrm, tunnel and lwtstate consumers further
> down. lwtstate, NBMA tunnels, the route realm and ICMP errors are
> unaffected, and the fast path does not change.

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
