Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798564736;
	b=DquQfVdNhRkVmxHOEWdCZffNq7JrMDSGtelt2EHG6Ol62ebxgv61G9ezU0QMnWcw2vPA
	 R9mnyABFGQh73iM6lT6lYnmLDe4NRKxLPS/4oZ73lNMK08fRszSLG7PWSVUebyxG8WOE3
	 IM37qAfjlM5570eR/BpTUuM+dZbR4p2cjvE9WRI8MerMnQt5SUkoXwI/Tb43AmScIuSuq
	 6jzBpwFYBah3CGT0uoyqVipkl6gmSnViWHN7IH40ciN2GzAykxVhSlx9XN/ahbu2Qhcil
	 25Oy7vix/FRPl8b/PZZfqtLlHaqHshhmJFXycmwmtVPWRRpqLamjXe3a3aD02s4oJcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
	b=F3D7OZLZtnB+rP+F5EQXZNcflhuunemXfSxmh5xvgdnAyk/+wggnhTFiDQOvNpRCHBg5
	 OMdK4czaZ3Fi1Se8McqdAnwrJtCZiP1+dDXIdd6+jV0f845km6MEyTnPAnYi4kUhGpbUb
	 OCuZmOUDdt1ZD5HQKLWijggNSZ9xCvGSpNefcmr4k9kz6qwe0SIkxjk+LCmfb0RHrWtO1
	 2UfKfNMILVWyBtUQAHkveSvXHKLwlTgThMEUCeeTs63kLCc7VUAt0TIsr7oCNN64f1vjK
	 ObYUUppBdiZpiIm1IMnxMWLiVUJNwwTQ/ciL9mlat/3H+xGgxMt2F/Xoaj2diqUVihA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU;
	arc=fail smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E2A606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E2A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiEDyxfU
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6820c8356e4so4854502d50.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798564735; cv=none;
        d=google.com; s=arc-20260327;
        b=A0PwTtKGx0JZy51eCB+nK5aDDQVFWjwz6AtYT4dBJnUKkzHrUyvrEdYZhLPWAAcgz3
         ymNZtp7PZhhcSjY3WqjMB1oDNOhkmefZFMd5vH43VI7ajXPWbBHCetvTAIaB4t3DazWY
         kZPFKSerMze4NNae0bo7fJ9MCJ8FIJvas8HkoRE8X4MsaJSEzVpWgjJKS5rZX2MrjPqf
         FfOi0Ia/lFHVBiJX7K3jQSdu5rXDLoXZc33gjqilCAtV3+si1FCBtDsXkXWIUPdY1IrP
         4iHs+NqTEPuBXKYlqdp0db7x4gitzfwnqVH/8QuxC9JcQhVMfVM+RrDnQ+3CSkJFNJD1
         Jjxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        fh=YVleTHgqtC6440UrCSeveMwaDweU5XNE44U/rqemZyc=;
        b=BWBD4JqB84BNstU0zYLEvEI03Q5hAT+4cPgvxqsUtyQRCiqiftmFCs/04SXlZ0pZXi
         io5FLdvHMHcHSqku9MHHb4tqMBUblH7tIFXLM6+v5w7Erv3gLdA8U0qXujkWeW3cHPI2
         tO7q4J68UGKcJrCf1KBJ7ZtOnb1g4XIvx6O3n+EQKQGkaY1T6MSNbQo9nrvoTgzR9XjK
         +UnM/hH5oIC+mDRdIlqBAsqDXIwYaWO3TqSonBvX6ONrCu3prZ9X5Bn6Wd9vxoTuBltH
         N3ZLNRCQgLhGEOG29H0RE1BXP7lGKvV/TrR0Lv9YKg29u50nJDmuMkTc1ozYkJ9JaZZ/
         wM0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798564735; x=1799169535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=BiEDyxfUl/mST1q1lLglLKWmUCZiGKLeWjJUzYdBtSJBPjRjvVPAfvTVygycvUBfho
         I5nbf6sW/CKDcPLYyYCMdHG2vhY2PoPrF4YtN5/0DSeuIcorFmYLuM9gQjN+SKaY7FoT
         pEp/4KKeQdpR85xNkUoiOVo+G/ScWmpSnQVJqItLHvtBIDUyhY869vI267o/RBCfFbb3
         tv/r3ywLA2qdeqGGYk2T6QMhdVfmmhZ7DztDhB+GGnrzvKPs5mWhgUt9w01+buow/vYv
         gnjh521PXDhRAGazHncJ2pCtPxKEM/6VEJtsRdiW+FNFZ7UfNQPUBPbC4xBc2mS8s/DX
         qztQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564735; x=1799169535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/rFIlFt6jCLnjn1ZjoxvWyywnshquwG60Z0n9tpTNEc=;
        b=eYSQ7A+pk6XLMXSaZWa6b/bNNyoiJFBK3WQDQJ29z75HvEnA9xXF32e3VdMfCOjrf0
         CEnQ3ZrylOZgU4McFN/Ftj/PQL6C21re3mhsFh1Z4YhfMYgOSJq2tXhy9NySgW9gUmeP
         Vdu7hrfIQ7PDis6b26UxhBxdf9gILEJm4ACFvX46e21eI8Gy1L89KY/XKm9/o1h2q3Lq
         WKI7s8Ze7BaQjFB1KH1+8eVQvvwK7ZUEiavtQS16W1DpeK+4L7PHWt0nAV4C05ZnuOEv
         wLu4aucPiTNIH0MxeI9jCq5QHFInbEc/glEG8fCvCX+8ZHSUdvjWC985cTzO8EoVJS6V
         V2+w==
X-Forwarded-Encrypted: i=1; AL+hErE5bmhqVT9tOsBNrlI1wDd/qRIEmABiowQH+ofy4PG/i5G3C58gLjsqzIornjS5RoqXrH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7VLNSSCInY9eu8uUYOCQ1z4L5LAjnOT91Ol/6sYUmkqSovOK7
	0jB8KIIATRaK8ilEPjFLxKpSy66l8fPtsdiQSNsaKhtdGroV5g4+bYcMN9hba68OMvOV6YA6aoU
	VsNkYUa390gmi6E8/ZkjOSIA4A8Tm3Nc=
X-Gm-Gg: AZFdTZeXtJ0BmDH4A3JwY9ux8mou3bYqEySZ141o6T+VKBZo94pYn1v7ufZSR4VasrO
	/8xILDtYc3jE2lj7p29NvydgdUWfWN7v3fTENeuOxDO3JRhgvnJsyTEtw3Oi4iZs+Urx2h9ARp3
	+mu3c1kxaE/4vLQvw4NT1FJ+1rT/gy+m+nfaU8q3mYoNdYMAGbkcftx7xNGS732bsu6sHV+Vol7
	yZRWymMvbLiUGR62fIL/eqTFnX0mliCqHlarql5mlb0oykvipBMTGtFk9STTRUUGLJQnLZRtwiT
	k1Bh8GLCzZ+z4WHdnMfXf5rg7E8q0Q5CLKTJgG0D5+qvKJrydrufnUOX9QV6HhyjaklBsc6cWBs
	MVLwG0SA6Tfckcd0Vb7aJegDc6TdMf6DPADkY2xxC0SBcJ+0j1ibCF08WmJjdefOCmaiD0tc+Wl
	1EG9XfciDREoTxwgjKzw5jnbjKjXdfVbi68k1s
X-Received: by 2002:a05:690e:4812:b0:681:f5a4:c278 with SMTP id
 956f58d0204a3-6820eb78772mr3558778d50.80.1798564735487; Tue, 29 Dec 2026
 09:18:55 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227092827.19088-2-bestswngs@gmail.com> <179855814569.2435140.6550107355122681933@kernel.org>
In-Reply-To: <179855814569.2435140.6550107355122681933@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Wed, 30 Dec 2026 01:18:19 +0800
X-Gm-Features: Aa3M54rBjAbUEy5WnmOlOtx2SHj5P0cLwNJFNmx3feNyzJC3DYiSBK4sN5VI_No
Message-ID: <CANgPUi1Rb66FPFFonvAAuf1Y78BPBBZgGhHiDcBHHVuX1iZojQ@mail.gmail.com>
Subject: Re: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in
 netlink policy
To: netdev-bot+sashiko@kernel.org
Cc: daniel@iogearbox.net, razor@blackwall.org, idosch@nvidia.com, 
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bpf@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+388b6aaeaf83499b@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 11:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> New issues:
> - [High] The fix caps headroom only when it is supplied through
>   IFLA_NETKIT_HEADROOM at device creation.

The bridge/vxlan ratchet is a separate, pre-existing issue that also
affects veth. This patch only fixes the unbounded
IFLA_NETKIT_{HEAD,TAIL}ROOM policy from b9ed315d3c4c.


> - [Low] The commit message says an unbounded tailroom "forces up to 64
>   KiB of tailroom reservation on every locally generated skb".
> - [Low] netkit_policy now rejects IFLA_NETKIT_HEADROOM and
>   IFLA_NETKIT_TAILROOM values above 1024, but the netlink spec was not=E2=
=80=A6
>

Daniel, Nikolay, and Ido, would you prefer the rt-link.yaml
"checks: max:" update in a separate net-next patch, since this targets
net with Cc: stable?

Best,
Weiming Shi
