Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310294;
	b=n/z6A2Ci79CwDtM4WvOe56s++iM+T7AhqMQl2QIhn5t8T93rwzhiak2yfzuJaB7q75rC
	 0qAtGRysgNnWuMS29tBNgMnYuRqVchmeYGBj7R17NDN+fxx7s7lseuzLN0P66OdU3hlrF
	 is520n1pIz72fl7D+YtThNiNuh7xn86rqkP+ZXmCj6/XpEeM4cCNB1vrsnk3gIOgB2ZSD
	 NfU3sdQUif37ngIro8PXf59kXhrq9QLZFTzVCNcMv/x/IFDCVIKtA5EVBLZDEMcMarPnF
	 fo9YzmGRCM/E36C5lekS7uv8mJaE0X+3QWSt1zu6lm9cw1Y0zw31m6YGcDik/BOtxSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
	b=tHKdD0scStPb0B/KHfiasw3pWL8n4gxjLZSOgbbj2vvgqWmplsXEwWkuA7uUJPHbBLRh
	 DCWC5mfa55/5wI0sl8o8J5iGNRTaecJzbKrezBKcVvN+YjsNkmVW/412+s7MnONvLgrNX
	 JaVLLpYLj8LgP8DFhGC5MIwYK7UsmLpTShhyReWTUUbKEynw6pM1t/3aIyPVyoMUtLozU
	 /s6fkA/u5S9DPYLa7VWXVjBU3rh8bobIpPX9tjL4f6CPQFh6vaEqWYwlZx3rOeQxR+pA+
	 /IlrY8t4AqF4SXMKKKNBExF342XZ3QNQAzAOhktpEzcv07bBhR2a0IZpfBfw3aDIivA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D4606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 15:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54D4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGkblKd
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3aff7fb5faeso4392031fa.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 07:04:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310292; cv=none;
        d=google.com; s=arc-20260327;
        b=MFOB/3etv4Db7MF5C5OhcbwlaL13jBQQ7BRZLvdQd914ESfQhoei5EmAqJ+pGJRUL1
         macsxKvzIDVwx04js+FhbvP+yBv+mRlq0sDsnZYs/Bmj/lonXqtgRd4eEK3DWOn53YwQ
         NSkNAToVHEqB8H1t2jLj4knzTbB0J+CRnHz+yEXthKDNKzTa3zzwKSSJuAF50q7nrRLm
         7XELY/Vso/0uz8SUtdMHX7ONEnC0aUtXbBewYpy+NIEyURDtav9KyYWZgnsSfZz9vMsy
         v+EeeYe5FDJuenll+TKKbW+N7XX5laByUC4qh4h5XmY4ejwJCA+PqQn8QWYo5v8ebWJy
         I+Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        fh=La3RSzrEBgJZ5HngayMQEOWZfuVEwTpooiBSKScDeuM=;
        b=B/s07775ZfzB8yHn7l4x2MR1nJBXUYyQqaG6bjpibTw9mM+ZrDJehrL9nr9tEJLLeY
         YQbz/aBT70xbbaiuVcyGiRvJbG6w4IHy9BKFS0dYgk1oyrQV+UHRADM6ZgzNoScYiGRF
         kaZV4eN8OnRnqSlgfXf9SjL2kNX4lbdYM5K7cHDgqUioRXg0vY1hwhr2OIEsd0Tuw2zI
         5s3wFzc/+SZsIDLqlcL4eICQQPHxQr7+f7VBkFeMykK7oL4m7DzRVLrfA/2UncfHDXKV
         jV+4K4BoRGF22P4mNRlEUpa7tgPJ0gWKEt2lGq66Mi9EA+i+Jo3ghQpJFn5AQwRzvPMm
         Kkmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310292; x=1796915092; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=rwGkblKdohO3bbnmNEoQoDUexi5M/gM9h1nVHQlOwxS5O8MM7S8S7ya3d5UfG5NF4O
         1WKDF3O8sfo3Cg1C4SDIG5dGPKQy4dXQATm6qoMraVUIgx7ZqfXdPybXtdclWGjwJXc9
         RroTO9n5fAHi52a8YV4bxOz119ZBNLqGDD2qzsa2B/grZ3lUaq1/aGtb7wGcwD2qH9au
         0d1hGJta7GWMm0CGR2U28yjNXbCo0f3AbZ9VxNTRWD6fTuzPyYcz+XCi4kmZDYZxYLFC
         clj+lw4/cV55hYrAdvakHq1yqhNFKJMKwZYWP/GYxGcClC4RccCoSEQeGjZBd9ppa6xb
         GJ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310292; x=1796915092;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q9+A+gVgfeFjYyVS88F2XNlzJC46Sgqt3k3uvJCc+Wc=;
        b=iDKkS6oNtrztLUTon2R+4mnL3KRBNp8aA7wJ7Xlb5WySvMZJIS+3vkJ0Sr+SbHmvLc
         4swP/dLaO88UBf1/XWF9axmiGCyat7AJqr1p1wsaYzDJyrUkqZU7eJfr7KlSERQtI084
         eXsViJQiqUon1BTCZNsb+NQD4eFNY7uILhXsvCuUfgyj2dy1h+3UOU1mdHwSYGIbwH+P
         Oic1rBvXgT1iiXjVdmWnwaUfA57yv2DmICQHj3LAuN0eg7Y3Ypi6VeLgd/SbKmAev3p3
         XA7Y6H8W/s6dsqR3PuoJ0yLklJCpYt5fnTHouEyjA0zN6u+fq8I3nymvX1wbPwvmT2mY
         AYCw==
X-Forwarded-Encrypted: i=1; AL+hErFPSrBIo8YfaNWx/1fToPLOsoHA5/WOaCsZ6zMJqFInk5dHhRBE8lQn3iEgOZ+So9Wv9Ko=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Fe7vmbUOUXtaV656uYrwqqPKPi5ADaOftawQCnwrDzW2Q7WrC
	38KECH2YTnz0Ih1PCrlLG2kpa1XXpcSyrQZH2HWbZIqDXceyyFvE0vgFa1lqfWyyHkJVBRM4a6o
	9tyoGeDMmDtsGG+FfIwsjsEQi9fXqnfQ=
X-Gm-Gg: AZFdTZd9gQtyNadJ+DxSLH0MpP0ox2O96bJE8UiCiVw0jSa3g5mRtpIhQwnReLVgscR
	vDpgP+1NdAYDOCrE2kG62Z3+5wXxv3ke3l4U5GifHymQV/Yycb86IpwvDog4hlXyppMPZfcoicz
	elND80Vfmqc2XTtspuqZxZWcN2blmdXZnY1vvShdMHYsCVyofbrY1JN2GHQ6zrL0aJtKIFD1xFm
	zjUGLjlZ1CRnNNm9kmJ1i7cQLoYWViYo0PqB2m37FcHEjwj0w/3c7O1Iam48Pqcs4xx34BsuPIK
	P8kKG3OqxJFgrNJwS0QxT2Qs95JtYnFv/xbW6eggvGUQqjmZK/WIJHmUZY+QZCS/VJpXa3P9Yfy
	XCpOaGqWG0S9FoKv63U7NKlT15cQKDrsCGc/0S6LvoAauJCnR2cv0ErTrvxEP3oTl/62YUGY/f9
	JLkUZEtJlocVNS0pPvifxTPwnTtkZy83LkESFAvYIypeV41Sefcg==
X-Received: by 2002:a05:6512:3a81:b0:5bf:b27e:3fac with SMTP id
 2adb3069b0e04-5c1bc822487mr15397535e87.57.1796310291614; Thu, 03 Dec 2026
 07:04:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
 <20261201075731.36746-3-kerneljasonxing@gmail.com> <871p7y36y6.fsf@all.your.base.are.belong.to.us>
In-Reply-To: <871p7y36y6.fsf@all.your.base.are.belong.to.us>
From: Jason Xing <kerneljasonxing@gmail.com>
Date: Thu, 3 Dec 2026 23:04:12 +0800
X-Gm-Features: Aa3M54qr3nT9FIRbsyC3lVTA3FFMG1SO6Rw8mFHuipANAEsyuyaph3sN4rRWJW4
Message-ID: <CAL+tcoCwAO7A2R0RSHhcgDp=LQPRaqc_7xY-i-jABoWcq+yD_Q@mail.gmail.com>
Subject: Re: [PATCH net v4 2/2] xsk: fill in header offsets for TX checksum offload
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: willemb@google.com, magnus.karlsson@intel.com, 
	maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	netdev@vger.kernel.org, bpf@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 8:05=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.=
org> wrote:
>
> Jason Xing <kerneljasonxing@gmail.com> writes:
>
> > An XDP_TXMD_FLAGS_CHECKSUM request is turned into an skb carrying
> > CHECKSUM_PARTIAL by xsk_skb_metadata() where csum_start/csum_offset/
> > ip_summed are set.
> >
> > However skb->protocol stays 0, the offload never actually reaches
> > the hardware and checksum ends up being computed in software:
> > 1. harmonize_features() strips the checksum features on devices.
> > 2. ice_features_check() rejects the frame on NETIF_F_HW_CSUM capable ic=
e.
> >
> > The frame layout comes from user space, and request.csum_start is
> > already the offset of the L4 header from the start of the frame. It is
> > checked against the L3 header length found in the frame, and the L4
> > protocol has to be TCP or UDP with a matching csum_offset, so the
> > transport header is known exactly.
> >
> > Only the L2 length has to be found, by parsing the Ethernet header and,
> > when present, the VLAN tag stack. skb_header_pointer() is used for that=
,
> > so it works for frames whose data is not in the linear part of the skb.
> >
> > skb->protocol is set to the outer ethertype, as the rest of the stack d=
oes
> > for in-band VLAN tags, so skb_vlan_tagged() and vlan_features_check()
> > keep seeing the tags. can_checksum_protocol() and the drivers get the L=
3
> > type through vlan_get_protocol(). The mac header is anchored by the
> > previous commit ("net: reset the mac header in __dev_direct_xmit()").
> >
> > A frame whose L2 header cannot be parsed, whose L3 type is not IPv4 or
> > IPv6, whose csum_start does not match the L3 header length, or whose L4
> > protocol and csum_offset disagree is left untouched, so
> > validate_xmit_skb() keeps deciding between hardware offload and softwar=
e
> > checksum as before.
> >
> > The patch is based on Maciej suggestion: 1) do not rely on mac header t=
hat
> > probe in AF_PACKET uses, 2) use skb_header_pointer and walk vlan tags t=
o
> > inspect the accurate location of each field that existing drivers
> > possibly use.
> >
> > [1]: https://lore.kernel.org/all/arKm5gCaERk6MaGA@boxer/
> >
> > Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload sup=
port")
> > Cc: stable@vger.kernel.org # depends on "net: reset the mac header in _=
_dev_direct_xmit()"
> > Suggested-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> > Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
>
> Thanks, Jason! The skb path is... tricky. :-)
>
> Reviewed-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Thanks for the review :)
