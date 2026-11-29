Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795991992;
	b=WoWN+fvh/WQj2Hjjre3Xca/N2QbQSTcIBhDHkTmTHxklpD8J+QJRz/AzZdcqbjRaOtRC
	 dg2wtqamKoMkF0lOMULYNPhsToTYhmpBkJOC29eKSjlrVXNB6PN2a6YpDnNC1XIw6nPuX
	 f6aah0GGyW6J2VR5BZpE3GbgZbUMpt5PWtl3bz/Zli6P8XmdqR47TEeiU7ufrtgR3d7IS
	 3b4aJyXLc7yyrFNm1J09SpsGjS9M64S6OsHVE9+DMhvdxbyS2XP/buyrXJylueaRLTnCS
	 uhK/+u6cblhyQJ9+G29WEplRe0ToJLFJ3lfVhQm01Hh3dGLysqpiobi1+BvVwAi4AXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795991992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C3tHSZv1/VvT9nZC9diqth51B10Jv4UyAFtK098Qlpc=;
	b=vYBpGm3IFdXGU4MX91krnEk4phpSjQcX4r0ZxPHm8gA822ru4dRONiduN5WW1hsAz7mp
	 0L9hRu5Khget5SE8N8t5E5yD7PhyIbZDEPS2ttSD83IFzGJRlv+IL4kw76BS2Qv1OEGO+
	 U79u+Jg9YOJsDDvgKDlHhnxbVTkNDNTjWCLbMkpWvbq3mgfmhF6ViIHgG/SCyULAeNThC
	 1Y0Sb9bdJ+5JW+9Kl12B8/dxU04gu4VuKl2r9KNuODthPouOxFPOaJEA5bvw414GurTOF
	 oNFyz6SxCihdVewdUEzHdff5yezRaFvKOQcXg4yuM8QIvMSH+i/bqHcKpRzwLVF88Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ojEwY703;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9740606A325
	for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 22:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9740606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ojEwY703
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a9f9473029so7377377b3a.2
        for <bpf@vger.kernel.org>; Sun, 29 Nov 2026 14:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795991991; cv=none;
        d=google.com; s=arc-20260327;
        b=AN6LkNGDJDvaRK8VIAIKGHHuWGrRw7RXodMPIcCZ+3YwCKYdHYH++NPMdlGYeWvshD
         7/un19dBFznwT6KLYOstRNLeRyibZ2lxnOXk4vzXH+h9yRSpCHPPhGt4iWtSJCfsSLpz
         SsBoAcfx+24csC0LvZ/yNvXdkXOJlfwfgFC+64A9u5bZdS4qFJqnSCXnkev1xtv1CMOr
         kVoZEhiPsaYZutD+6FS6oYpS8qVGhgTj5UKqoKMrYBxDw7dEJxKNFOFzjj8s2zrhIh2W
         XCWmoZd2GEWmO3+/lDPsPBYlZAfyqdc1iLmZsL3mqYCj7qKFJ07ahkfI8tOhDOn/7U3F
         lvhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C3tHSZv1/VvT9nZC9diqth51B10Jv4UyAFtK098Qlpc=;
        fh=XZHbuvseX9TDcaAVJLYhueOeeNy9+5LKwiKGGRnON5Y=;
        b=H/ouCf6ffcbxy8po1QgzTMMuWK1AfbGOuCiDAqhU9WvOwQi0sqBK7SJdHswVJA+bbq
         L/bjZC5qGyauxXbevpUx2bLsabUh95ctRid1RSk0AIE4IQO4knMK0szj7m+hLE9IO1d4
         6LwbMWGyt5Gtu0dzSgfbGkPlIcXFhyoKl+RoLjM3T9+SijSsuIWjZN9c3I0vnIU6X3p1
         0Pb6MeY4JscbHEviqrmR3h9tofuPhRRc4J31wuXnFcHh0NawWsovIACNKEuLWAk3jeQm
         f/FqSrB31zsvjNuVdGG+wqGSTBn0QFUh0ggeHDIu30lOT3BGAdG/lOV2VusZ1N1d3a20
         Co0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1795991991; x=1796596791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C3tHSZv1/VvT9nZC9diqth51B10Jv4UyAFtK098Qlpc=;
        b=ojEwY703Ygt4P8Z8KRGolOxz4w+N4irTzgN7fGbMPUWIXIyPvTLm3xxz/ZRDJ74sDy
         NNRM9MkUbea74LeuRdwdL1Yq7cVP64q3aQ5XLm+gS8U4k3TRW6H5mdR/9AOfrdcSvFTB
         WQBPu5zHNHhKeQoS6rpq1W8zJthh7xn30+o/c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991991; x=1796596791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C3tHSZv1/VvT9nZC9diqth51B10Jv4UyAFtK098Qlpc=;
        b=Wj+q16WuCvVjgkXA/AL0yniNZiTJ6g2LkPDOHUm0lmfVf+7YDe7KwrEsb0uXltejEr
         Q4Ht3/mxuy/IUcZoMWqR7YuhNlFRzBKNUR1XlRwEMWfkO/CcmJwPmii0XUX72Ux6aJFp
         Z4e8wbB/vn52wtSFmiS7AlsRBZUpLXFcrS9+DLjL0eK5FfAXjOSYhoegdoqRPQCVvPV4
         32ShYbt+gJ+OJ/hCWVKZv5Wf73iVgH1E1KnZBDYBnDNZajamOuoqbY/GUUeHPfV3uno0
         ao0/hohmaTEZULToOTg5vdv+7kloqq8ao9p/U6UsIq5yZKsSQBzgkMvmfB+THsi82J3S
         Udew==
X-Forwarded-Encrypted: i=1; AL+hErE0izQ56XwiNslx7XZYidPdH4+xfjbmy0pBSwmDoPJGLFPzkstmkE7lm+Myq2gmEVG5GKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Nq+4uXIirIxW7b3qgQHWI3X0o2cyEazBHXwOf8rAs1eJ5JaG1
	XoDnt53fJa29H4f/t8XNzrTGFU+5AWXNqx6uyXMxLwbd/DCInnbDOeNejWoj8lZvLnta3xOSrvv
	XGFy65zLW2e7vESputtDjO1uVSPYCLRjvQ5RXJaU5
X-Gm-Gg: AZFdTZc2g2U/gW/1raKMeC7tP8ximb8inQBDcVdeF8CBk0U26zc28ITFTnRGTo4QF6/
	WEVDvNyFliEpqeaFEKVncxw/KSH6/2tLjtKS0UZS7uGD5ag3XisOUIcDuimPLN648niJQNOX+f7
	bEyAdRv1Tay14gVAFa5Omi8Rx42aZAoWOeYptdfWjhiQstGwUzCO5UGuYA0ymdkya0KQnTrscRF
	pD5e72hCyVSyheFrLiYYN1S+n82JgytpAy8hAGcCLLG/3qFGXK7imfXq49X560iF8UwFabMzwYP
	KVUv4JIUooF+RHbTkM8R4vysiklMZghCqymbvqQzbZ2gpHZW4O4EubIHXgM/oUrOs1Ux27++rhq
	wrNEyratu8jgi+/ujHZpNEP6TuC0Wgw3SxsC7w1rRE3EQDrQzcMlDLFtNxiT4k0j5JuZiFQVZxF
	uxrrZNWR8i+AmS+lBuFBU6hR9Rb/UmqAD9Fp7p8cDE/Ur3D73nNZVqi6nkaHjXq2ADOw/6YvLIe
	abs
X-Received: by 2002:a05:6a00:1789:b0:8b1:3137:d78b with SMTP id
 d2e1a72fcca58-8c87d31cfb0mr31406618b3a.48.1795991991023; Sun, 29 Nov 2026
 14:39:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-J9UK.v1.r0.20261120103344@mojatatu.com> <CORE-J9UK.v1.r0.20261120103344-1@mojatatu.com>
 <DN09UU4NHKLV.29WR92GGDPBP5@gmail.com> <willemb.22774a928906@google.com>
In-Reply-To: <willemb.22774a928906@google.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sun, 29 Nov 2026 17:39:38 -0500
X-Gm-Features: Aa3M54qmDStLbVQSaRhqxg-gLIHC3Ea95l938slgodqcTYhehdR63pu4dpDmDCI
Message-ID: <CAM0EoMkHcEp3g2zmwU8reyt2MmiuZFB8O9wXkeWFsS_Em8v6qQ@mail.gmail.com>
Subject: Re: [PATCH net-next 1/1] net: neighbour: skip the stale dst lookup
 for a redirected skb
To: willemb@google.com
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	bpf@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	Victor Nogueira <victor@mojatatu.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 12:08=E2=80=AFPM <willemb@google.com> wrote:
>
> Alexei Starovoitov wrote:
> > On Fri, Nov 20, 2026 at 07:42 AM Jamal Hadi Salim <jhs@mojatatu.com>
> > wrote:
> > > Skip the lookup when skb->dev is already neigh->dev; the parking
> > neighbour
> > > is the top-level one in that case and can reinject the packet itself.=
 A
> > > dst that is a route via another device, which is the sch_teql shape,
> > still
> > > takes the lookup.
>
> > It doesn't. The check never reads dst->dev:
>
> >       if (dst && skb->dev !=3D neigh->dev &&
>
>
> Please resend with this revised.
>

This is a bit confusing=E2=80=94what is wrong with the code as is?
Unles you are pointing to what Alexei said - I believe that has to do
with the commit log (and not the code).
If I were to send the change to the commit it would look as follows:
-----
-One packet to 10.10.0.2 egresses va and the rule steers it through vb to
-10.1.0.2, whose neighbour is incomplete, so it is parked there with va's
-route.
+A packet sent to 10.10.0.2 egresses va; the rule rewrites the nexthop to
+10.1.0.2 on vb, whose neighbour is incomplete, so it is parked there with
+va's route.
----

Alexei already acked it despite that.

> Also, typo in the reproducer: `10.10.0.2` should be `10.1.0.2`.

10.10.0.2 is correct.
To clarify,  that is the sender's destination which makes the frame
egress va and hit the egress rule. The rule then rewrites the nexthop
to 10.1.0.2 on vb, whose neighbour is incomplete, so the skb is parked
there while its dst still names va's route - that stale dst is the
bug.

> Please do include a Fixes tag even if sending to net-next.
>

Ok, i was intentionaly leaving that out in previous net-next (most
merged) and argued many times with sashiko that it is not needed, but
i just checked the docs since you are bringing it - will add it going
forward.

> No need for a series/cover-letter for a single line patch, and please
> do make explicit that this patch can be merged immediately, is not
> subject to the other patches that the cover letter refers to.

I sent 00 to helped provide context which seemed useful in this case.
The previous revision was 4 patches and under a different subject.
This one carried one of those 4.

Note: I understand everyone is overloaded (so am i, I have a large
number of patches i am holding back so far); my frustration is that
this has been sitting in the queue for 9 days - if I resend, will I
have to wait another nine days just for a commit log change?

cheers,
jamal
> --
>
> pw-bot: cr
>
>
