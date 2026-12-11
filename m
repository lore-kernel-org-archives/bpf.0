Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991406;
	b=ti9Gj1cK+s4wOh1jfgzx1bnSFaNFXAimDVfyocCcT5IIKE93dL77p3l9TYXXV54bbz/i
	 C4OIHvCWQKY8liBO1vxkukDj1euROQQCteGjc/nI/j9KJbLHLbWWPvWgBhWZ+15M548Jn
	 dzrYR24+8XZ2MVb4OLVvDPCHnwpgD4lPqX3KSu3GBc1sJs6P5Kfa9CDMbHogyVBWEEaAw
	 ZLHj5d0hTfgIna8+AiyspKnDAlsGnKegBVhwQcmBTzaMGK8oTCIdkh73l6RNhMZf4xNY+
	 e6KcYJtlv0NjByLUQgcUPLQJgqDB9D8ixErAXYu3WMC83OAIcK5hztsLWBsAVH4p/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
	b=vgcBPiqKNXIGpsH6mMx5o1nFMYP+VThJIbxKqNEiqIUzia1r8Jm54YjyF4WtODk+Bulm
	 ZGE/GG1BKYPPlpj6BR+L8Qr5Q7vtGXZfr0R/+2X8Shwt4fRqIJegIvhajz5L9siHxLB7G
	 lv/Bxk9lDDFbs6V6JU/IrZygWvrI53jmzP5ZrgIiUeQ/JRPmG/ck7pdPMofgCnhga0YPD
	 I4S8hxSzPAeNhAavchUHGeAM8XxWny8Jy5S89hTkgkORPZPLzyViBQCfsS00xEUPNbG7J
	 ggsTm702gOIdvzPIngeu7ZUfKUeBSYAKrSxwxPd8l7d89pNb4Ehva3VWM3C7lplRexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEKRsJiX;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F78606A325
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F78606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEKRsJiX
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f20c3aaa5so79191385a.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796991405; x=1797596205; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
        b=UEKRsJiXOtvuARsgTxpv5m7GoDLCRr1ZOPD1dnDN7uNNOwPMdRgnq+NWd1NaXN3v3B
         BOeP3pIu22ckEfNkSq21orwNCop6pzXEUQgkjPek6ul0IlsZdj+nTJUIR7q0sLNMXiQJ
         UJEw/SWFwYaluFQueEAtYC59V9xGFYsODWs59/kKvReeW1gge6vfyICqtRaovZiAlFbl
         UKIPx8QIZXirTl4xtu+5IymHSJuQpET4wP0gg1kUSp2LR6kgfmbBZXU5GSb8kiGVgSeN
         qjJIJaa7FkmhQVA1Qjy5DaSA9sskNw2WcjdmI9qMrLo3AiLHMVNyXgNMUwo6S6FWO7Sl
         Vo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796991405; x=1797596205;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h+htqxyyNO72uMahXghUXYdtlHGyAdQN5fD226Hu204=;
        b=HxeyFoGGHk3GrmesIW7p9PpgV7YkMj9DLqh7Jnj+iRbJIrIaYFFx0YOH0DQIXoa44v
         ZHoPacokaP/t9vVUjV0h8fXlfZiS8vIND4a5h9V8phemcxmjm6LBylZdwWCRKBazmpB4
         y1nbJ2CGEhH6FlZK9pmtbsKzwrnKQcJ7Z+Ch77aI2vUmTk8WSuLyOqLf6KehfLkmAeEY
         zq7+upY76XdAkLSJhAFgz5/eEexaw3nVg8L28Pb5FHjai4aQRKrYdnd/a/bsynzBv/6/
         XRHGrAhGAmGqDGzZAVO0iabBVrnmiFDgyXbjlSOGAjA50stbD4Snrz4XTLRFKbSlUaQU
         UvcQ==
X-Forwarded-Encrypted: i=1; AL+hErHoGNdG3Mv8XUzpowF8yqAUCvTmKrJeOEqcsALPXHLCmDAVo1m+j8QoSgliqEczGlyprqs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iA3so3WC0VbsB6WTBkBSp9tMvZSV3p53PqOIJ/6DdO8YHGtuJ
	dD27eWtWmyzDqgWK1Ge01vKgsxQoTXQU52E98Gz+JPKka2C2V+LelzbB
X-Gm-Gg: AZFdTZcX4yEfa/344QoeYx7EmEn40asqGcFPPRaZpXHzIBYprnAwPAEeWA1U5bXEfxZ
	rnomexZ7xhHYNn3QpptaRDKskNPSilf8mhwOaCMd8lLFW3ioqkK2hJzz4kQsgEv6vyz7DNcvUV/
	JcjUOqCrTz5jE7fBgp1EDPtc+mEBKWMSvm7G7EWwoXajcvtxfXIEAzzQvzXDCeHEc/AmdUOUH7a
	Xg3rEDUhuwuoYdnrtbaUYpWmjHQvzAvZy1wJE0wLQ0EPZPTBrTHwIVN2txsYjD/1iy5pm23hYmY
	2XeG+GuhEdpm6XRrPyqh/kvgLAAoweRq+foFOof4xPBXrFgmayLxAfJ5IiWSN8hY7Hzi+19pSu7
	EyEYKmPFPqwgIcFg54r/E6xxM7JwXQupigjw0n9rCue1r2Q4m9lzhPbYPY1II8b+u1THa8bwpay
	nFscgNqcwJfFgrhy4uE6vajFBijAiVQGJXKi7CDjC44n1s9eRCWU2YmYqj9VK0HKkCiDDwz9C8G
	+aeVh0zgM9edIqJ8O6Zx3l9FuuECwlciL2b0sEouDjYhRxvkqbS169dKaivTlkJL7vc5wGcbtIw
	2WVGtP0xz8XGvwfmKm+x3xxyBQxG6QHafQ==
X-Received: by 2002:a05:620a:2682:b0:94a:ce14:df79 with SMTP id af79cd13be357-94ae6aa0b3fmr364927085a.5.1796991405266;
        Fri, 11 Dec 2026 04:16:45 -0800 (PST)
Received: from localhost ([2600:4040:9399:4000:e553:72e5:7d37:c7ef])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3e8f3fdsm20030986d6.10.2026.12.11.04.16.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:16:44 -0800 (PST)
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
Date: Fri, 11 Dec 2026 07:16:43 -0500
Message-Id: <DNHWAEEB964P.2T97L7ZV2UHEZ@gmail.com>
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: <netdev-bot+sashiko@kernel.org>, <daniel.zahka@gmail.com>
Cc: <alexanderduyck@fb.com>, <kuba@kernel.org>, <kernel-team@meta.com>,
 <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <pabeni@redhat.com>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <hawk@kernel.org>,
 <john.fastabend@gmail.com>, <sdf@fomichev.me>,
 <dimitri.daskalakis1@gmail.com>, <mohsin.bashr@gmail.com>,
 <edumazet@kernel.org>, <linux-kernel@vger.kernel.org>,
 <netdev@vger.kernel.org>, <bpf@vger.kernel.org>, <daskald@meta.com>
Subject: Re: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS
 hash fields
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
 <179698941606.3148.4300978971225346464@kernel.org>
In-Reply-To: <179698941606.3148.4300978971225346464@kernel.org>

On Fri Dec 11, 2026 at 6:43 AM EST, netdev-bot+sashiko wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] mpnic: exact flow_hash check in mpnic_rss_write() drops L4
>   hash type
>
> --
>
>> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/e=
thernet/meta/mpnic/mpnic_rpc.c
>> --- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
>> @@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
>>  		en |=3D MPNIC_RSS_ENA_L4_SRC;
>>  	if (flow_hash & RXH_L4_B_2_3)
>>  		en |=3D MPNIC_RSS_ENA_L4_DST;
>> +	if (flow_hash & RXH_IP6_FL)
>> +		en |=3D MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
>> =20
>>  	return en;
>>  }
>>
>
> [Severity: Medium]
> With this patch the user can configure supersets of the 4-tuple, for
> example rx-flow-hash tcp6 sdfnl (l4_fields | RXH_IP6_FL), or the
> 4-tuple plus RXH_L2DA. mpnic_rss_write() was not updated for that.
> It still uses an exact comparison, flow_hash =3D=3D l4_fields, to decide
> whether to set the packet type bits in mpn->rss_l4_hash_mask. As soon
> as the flow label or L2DA is added on top of the 4-tuple, the TCP/UDP
> bits are dropped from the mask.
>
> mpnic_rx_hash() then reports the hash as PKT_HASH_TYPE_NONE, so
> skb->l4_hash stays 0. Every skb_get_hash() user (RPS/RFS, fq,
> fq_codel, tunnels, etc.) then throws away the hardware hash and
> re-dissects and re-hashes each packet in software. There is no
> correctness problem, but it is a silent performance regression. The
> flow label case is the standard PLB setup that rss_flow_label.py
> exercises, so it is not an exotic configuration.
>
> The software path already treats a flow label as enough for l4_hash
> (see flow_keys_have_l4()), and other RXH_IP6_FL drivers keep
> reporting L4 hashes in this case.
>
> Would checking (flow_hash & l4_fields) =3D=3D l4_fields in
> mpnic_rss_write() be correct here? Or is there a hardware reason the
> hash should not be reported as L4 when extra fields are mixed in?

I went back and forth on this after local sashiko run. The way skbuff.h
describes the l4_hash field made me go the route I did:

    @l4_hash: indicate hash is a canonical 4-tuple hash over transport
        ports.

    PKT_HASH_TYPE_L4,  /* Input: src_IP, dst_IP, src_port, dst_port */

However the way skb_get_hash() is implemented suggests that the l4 hash
is less strict, and could perhaps not include the l4 ports at all if the
ip6 flow label is present. I'll hold off on respinning for now.
