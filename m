Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332891;
	b=So2k07G4MBtrAH+MR0P74Yd/ohxlGCbl71+X/93RhvccTpWtwMitAahtlcLjlNnV2U9r
	 vMIuT6LUgNtHOWgpHQhchyopOgguZfR0dYRQ14BlmTcXhJ3jqlsxmiZQsQuZY0gEvgGJT
	 AulUITHxCV4cdMMJEvgwfGft7sg5BPPFTqi1PQfm2V/SEFSkZhUR6Z90yuz2V+wqH9TZi
	 LZQjy2VC88gE9Vi+0tyzqPwOqGD0x62lSrVDcSoOWX/ac/y9ki9BnbpVgY8Ay4RwXSJ0q
	 op0YS2WJTmFz7zusldkt+nspnF3u8OXTwcvrPIOYz80TU251JZJNLfaDzPuV1jpPsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=dr1WwXs4c+fQqeYweIMNxF5VwCHQXm65z1WAT2yLTas=;
	b=Rqgib91MnpqQxgCgtnYLnAH0kQwLZXPTnqZ9H1dMBC3cJIB0IFr5gwRyQbBIfhjsK8dY
	 tjPsKgkdvIjBMjfb72XQqc6byELM065BZMEBxMqyDvzpmugNegr6rpzT1iTD2VZfxxGGo
	 j3pnhCHsYkFutcwmsyabPfzfNoh3w4JXrZPVD7jeUqNS64uz8bHMznQROk4vuIOwLinsO
	 6Xf2AvSbH/wKGRLT9WL6oM3smBr4xAJ+8fLwOhmIsMD/ynVCWK1dX8jB1/TrMe/p8HZtu
	 6M18ymXn6cozWjjkxY4boEu34LTK1YBOHdwZj96sUPt5pOWn1bnuiwlL/Y08QJQ5lSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLnxPNlA;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF4E606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLnxPNlA
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923f3cc84f5so4183836d6.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 03:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332890; x=1797937690; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dr1WwXs4c+fQqeYweIMNxF5VwCHQXm65z1WAT2yLTas=;
        b=lLnxPNlAf6b12KUV+ei5ZMWOYwSh11AwOaRDq3xTm51XB2J48xZZ4OOXztRMg/wu6N
         rVBGRGCPj3TAv3bsXOfUJKoKPadW/sxyKmxZ40KuQgC+g+tKkauiE2QjrHMJcmlmBqW0
         bvqeUILpcs3t9+8kgMFOZtI15KeSJL0N5i3Fmc4Athj1fQUVylwEK8BJgCNkl9JGYvsR
         zoirT24YUapB+XTZ78EUofoGIRS+83QQI+wJaEfZEn7su7OG3a52OHXqjzOtlj49+TDu
         91wfeRAxdi50mP4Gp7acy/Nxc90BslEyqbKq0XYSUwMwRdqqv7XoLNOOjvIZIwizTirU
         W4ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332890; x=1797937690;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dr1WwXs4c+fQqeYweIMNxF5VwCHQXm65z1WAT2yLTas=;
        b=DA4qSuswkxuZNkU/Dfe018dLYXd8Mx3/d0L5QNuEpNYWxeSylwDyJEL1ljjL9B8Hvn
         gYNaA6XemXHz8oN2wU2e8M2PcqH++k10vq2yw6CqNla79rHxBuuBL4o82u2+YoKTmM8T
         zU45Pu+i14Fl4iEHHQTyAOkhTp/Ac7nrzNV3ssrF558yAf46x/Rvl3oDwtenU0Xh+r4o
         CLpAo9PsgxfbARYFvEuSxZaOGsuQ9pBrVL1vAW84hBFFfBS9pQmbkmh8ossmqHppEkL4
         U8OUO2CG+kZvPR4mrc0sJ4S7Z5LtU8SUVIN3toTrbqtvN8XD6CwjQTcM3ATWYbH69nfr
         BSzA==
X-Forwarded-Encrypted: i=1; AL+hErHqtxsMIq98BhgzzkBZ39sjRnBqrn0275oUwcFAwBdDxuwhr3n1wrpw/q2K+fh8yxbnXCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSfHOPi6SJktRgNJ8kmrQjmGcfB1T2qz6P/HCqrU0OU3JJfkF
	Y3Mn/jdlp7IPYQk39/HPqtCCda2oar6rR0chq4BzbwfWqn12o4n1cbOv
X-Gm-Gg: AZFdTZetiAdzDe/3Tqo8n1sY7mYnClAK43I08319AKtpIF9lqPRAXHGv5MuhVmPbiYI
	UGg/SW/Wf7qaz5bs2jBa8IVg/J2d7X1N/P4cxbFCsDABhfMPzROkCIkYD/l0F2JUJmgiKH8MgbQ
	o1eDO3UG+7jpvBrtM2mN9rfeok0WS3TIOwtLmtOPG1B35nlqxON4VrC015Wa4ESObLe640iJPW+
	JHtbq2D1vw1wri+PC37uYbtpaFzzYwXmHiftEZg5v3SnER8NDBwQCwX7cDdnD5oVWOAw8HkrHY6
	+aOOGOgqBokcxyNpI/5UNLJg/dpuCTZsLIaOFePm1EFJ6VRi+XTP302jsOEdS3vCbRhxOc2jnZv
	iQw0tZ8Ne3qOYLeOmgWNs8miOeaF0zxQ3J/1aoby+NSzzt0nxg2RAZmmg+JaCHOZZ1oPLsXyWF0
	GRzgMB727gpP6IPT0SbsW78P+EfYa8ndNg4JijAG+CgwZfyynrhqtDym2xAb5SR3Gg3H+BxKbFX
	wRbu5cKwOdUSM4xr/rApgxuBuzlGh8zSzAB1blrO5qfKtvlqct1s3g9R3wZ0fXUbax/WPmOEjYs
	PHNtpZ0OnpXhpy1IrYKaaXGOWlz85dIxwDWSHrjqmuuUBcvJfrhvFFk=
X-Received: by 2002:a05:6214:2f92:b0:921:2316:ec5d with SMTP id 6a1803df08f44-923fc0f1787mr165459036d6.50.1797332889605;
        Tue, 15 Dec 2026 03:08:09 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9242b0175dfsm2781916d6.25.2026.12.15.03.08.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:08:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 06:08:07 -0500
Message-Id: <DNL9C21FUVGH.P2Q2OPN4HW75@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS
 hash fields
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Willem de Bruijn" <willemb@google.com>, "Daniel Zahka"
 <daniel.zahka@gmail.com>, <netdev-bot+sashiko@kernel.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
 <179698941606.3148.4300978971225346464@kernel.org>
 <DNHWAEEB964P.2T97L7ZV2UHEZ@gmail.com> <willemb.353fa43ef41f2@google.com>
In-Reply-To: <willemb.353fa43ef41f2@google.com>

On Mon Dec 14, 2026 at 10:52 PM EST, Willem de Bruijn wrote:
> Daniel Zahka wrote:
>> On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
>> > Thank you for your contribution! Sashiko AI review found 1 potential
>> > issue(s) to consider.
>> >
>> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>> >
>> > If you believe none of the issues are legitimate, please reply to each
>> > issue of Medium severity or higher and explain why the AI is wrong.
>> > If any of them are legitimate and you plan to respin, please let patch=
work
>> > know by including "pw-bot: cr" as a separate line at the end of your r=
eply
>> > (one such reply per series is enough).
>> >
>> > - [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
>> >   hash type
>> >
>> > --
>> >
>> >> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/ne=
t/ethernet/meta/mpnic/mpnic_rpc.c
>> >> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> >> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> >> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_has=
h)
>> >>  		en |=3D MPNIC_RSS_ENA_L4_SRC;
>> >>  	if (flow_hash & RXH_L4_B_2_3)
>> >>  		en |=3D MPNIC_RSS_ENA_L4_DST;
>> >> +	if (flow_hash & RXH_IP6_FL)
>> >> +		en |=3D MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
>> >> =20
>> >>  	return en;
>> >>  }
>> >>
>> >
>> > [Severity: Medium]
>> > With this patch the user can configure supersets of the 4-tuple, for
>> > example rx-flow-hash tcp6 sdfnl (l4_fields | RXH_IP6_FL), or the
>
> This is intentionally accepted per commit f22cc6f766f8 ("net: ethtool:
> support including Flow Label in the flow hash for RSS")
>
>     Willem notes [1] that Flow Label is defined as identifying the flow
>     and therefore including both the flow label _and_ the L4 header
>     fields is not generally necessary. But it should not hurt so
>     it's not explicitly prevented if the driver supports hashing
>     on both at the same time.
>
>> > 4-tuple plus RXH_L2DA. mpnic_rss_write() was not updated for that.
>> > It still uses an exact comparison, flow_hash =3D=3D l4_fields, to deci=
de
>> > whether to set the packet type bits in mpn->rss_l4_hash_mask. As soon
>> > as the flow label or L2DA is added on top of the 4-tuple, the TCP/UDP
>> > bits are dropped from the mask.
>> >
>> > mpnic_rx_hash() then reports the hash as PKT_HASH_TYPE_NONE, so
>> > skb->l4_hash stays 0. Every skb_get_hash() user (RPS/RFS, fq,
>> > fq_codel, tunnels, etc.) then throws away the hardware hash and
>> > re-dissects and re-hashes each packet in software. There is no
>> > correctness problem, but it is a silent performance regression. The
>> > flow label case is the standard PLB setup that rss_flow_label.py
>> > exercises, so it is not an exotic configuration.
>> >
>> > The software path already treats a flow label as enough for l4_hash
>> > (see flow_keys_have_l4()), and other RXH_IP6_FL drivers keep
>> > reporting L4 hashes in this case.
>> >
>> > Would checking (flow_hash & l4_fields) =3D=3D l4_fields in
>> > mpnic_rss_write() be correct here? Or is there a hardware reason the
>> > hash should not be reported as L4 when extra fields are mixed in?
>>=20
>> I went back and forth on this after local sashiko run. The way skbuff.h
>> describes the l4_hash field made me go the route I did:
>>=20
>>     @l4_hash: indicate hash is a canonical 4-tuple hash over transport
>>         ports.
>>=20
>>     PKT_HASH_TYPE_L4,  /* Input: src_IP, dst_IP, src_port, dst_port */
>>=20
>> However the way skb_get_hash() is implemented suggests that the l4 hash
>> is less strict, and could perhaps not include the l4 ports at all if the
>> ip6 flow label is present. I'll hold off on respinning for now.
>
> Indeed, when it commes to hash entropy the flowlabel can been taken to
> contain the L4 bits.
>
> So IMHO the less strict interpretation holds. As indeed seen in
> flow_keys_have_l4.

Thanks for taking a look! I'll switch to
(flow_hash & l4_fields) =3D=3D l4_fields in v2, so that the full 4 tuple
with flow label counts as l4_hash. The way the device is set up, there
isn't a simple way to tell per packet if the flow label is 0, so I'll
have to fall back to sw hash when just l3 addrs + flow label are
present.

pw-bot: cr
