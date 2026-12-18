Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599907;
	b=bujXm/ehXA9X3fZLpJ+EkD6+SZalJrn5vTrMK+qfQcRPav0MmWOqh+f6mHI4ocLWPDG8
	 /5jfz5mFFa02BNdfDtDvtaB7PV8z+GhUOzWj2HJGW6Q8R+ZdOvLTnOVdWlSDorgzENHit
	 S2MZ9gkZs+lSVHoNPBgz4DIpSJTgu1aiwMJse5o9vcJ6BGntMXpQ8jR1SBdp51kp+9Nza
	 0ilG4pQARWKhUdb+8S5AvxynN7zPKZpa5y3UdQ08/J1opn2Bn/wz5k0fIWkr9HUMsjbKi
	 2ywY0EOnD67S3eVFTIWMbhpFeO1XX8b5TT9Hu5itKrQ6P3sGvlHmPICEPHnrFpVITtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	b=HQiIonBTPCbelWTjxzqBfMKD+oupeeW/oK6ioONsW5WU0YbShwdj+e0GzR09kVDJMs7K
	 htjLXAN5v/LTmPWI//OQg+q0HqgP4smoF/d7RaZTCVuD7pB+NS8O76q3ovXp8fVuNlQ+R
	 ll/JrKYavNq4TZQIfk1Yv8yEbPEO7APOcVfCM1bC+d7c/8l9sC61Wwg2xSwNCyA1wXsLC
	 sb1Epu/httkve8UNExRiSV09J7a3lB4YkcnzsxQVZ2CDtQgrSmqUUCUYlf2zeR2IZr50c
	 EK+3grFc6QBP+pEkkeP06evTiaNGOb1QrtmChMbb9QruzX+ChZf46ykXtLuwd8lBljw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F468606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F468606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=YjIZoeYp
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id CD0E33FCAB
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 13:18:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797599898;
	bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=YjIZoeYpzzn04g7c0vesBoDxQ/UW09iRvjp8qqnxB+LWyNev4bGmBwqSWZglsatYs
	 5JuAFKAEfyuNO0d9n/1PF2hibxYMh8aHZMIF3tSNIEUWg01CwarDNJrNp/BG+Rp/jV
	 CPcV2qlRjC4rjywkHsfzqqPQw6ROBbYo50U3I0rlocoE+DkH1c63e9pBl69v1ILh/U
	 ZZSaO4ATZF/e8SzVn21xFb5OYO2dZ5C4SmRjovrpWyOVkm2a2pAwN5oDBG0pqSSG4N
	 kDFOgWe0xyD+ZOKspcD9tKB3JBe6eJdxjOZAoxwOJYQ2Y59Z+gUf1ntnO0ROngjKO3
	 HCfpax8tzgSnfEun7EFyyhBc7UFB3cV7bMxB/4oiWV74NRmEGarYSSp///EFbOl2Wo
	 bBy/ZUb2XIDG92/yR9h/xGevc0TYKj/M0rNvr8SnwS3O6Y4SYNN6tGwngHZ5uqeoPo
	 qdGHSvX4i8SlBweGsL19+zp06StQ54T81kXFU4n4pMQYechTF3mz/ZnMH6qKjLp+o2
	 l0nEOJcuAhAugF1UJyJ3LHVmH2LZQjV75O5bviu+Dij/DDBoufPiUp0QTAOjtT4G4o
	 b0jpyd6p73bbcgrDNmRxyKyJ3sXWAUwaxf4JKei2EzBrfA0KcRvtOW6R5s/Nt9mNK5
	 mAq/EX164zr2GEnxEr7CBXkY=
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f27b91so1599053c88.1
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 05:18:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797599897; cv=none;
        d=google.com; s=arc-20260327;
        b=SFRx2m5Y2c+Bm4wjMxxH1H196Ha6qL3e+RZgndg1u4iYOIdUdTAIXZSei2NJ4saXRm
         spLUCJyfQGZRcJmaznXinX5WacBdDflEzgrZ2OXYM/Zh0LImOsYDSdnbmwRJjUNYNIh0
         nHeHg7GPA1iLc2orDAPWk9gcaektFDacUdWIgZibqwnA36hhSvWTbQogsrFT1JazJ7Cx
         d5yRq8SdKDQuj6UPl5+ZQh+2fduaLQcN008BimhZ1A7OaBVtDquCrZX9Qy8MNQSkPzBP
         Y4qTXgN7aigjdDr2cgiUbE8tTjgnaccStD6+9JMpcKp/zRcivWP87/+Xg2RakPmTwQbl
         RqXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        fh=pvSaleOdWx0oEN+JampwDfwmPX0aq8PbzIXpWs/ofSk=;
        b=ghr+u53HUPr3+PEd5Ah2VBcZuEta1sgRlEGwc9bjsrDscLTI9DEr/RODGucpBCgjKc
         NNZdDFymKdstkVJE6bIvfb//00cBiP76RT83gXNWz+ePMG3QfkrR2SNJ24wsdfpPbEpA
         0SmUFR1vAAnAF2mwNP58DOS8AROqUfjIKQsJE7st4CUyFG7UR3Gu+APN+E12Y8OkSQkj
         5KFRUNVDX6Lebk34fz8oa2sUEbrOBvHNXLDIHHGsYUPF8JHH+SevqVNFZ7YMzoYflSKM
         oZJWFf7FF2MBsDXyB2JZ3rHaT6w14+I2LntJD/VheGfKGjCd8W8qzswGVCh8mKCbjAXJ
         peeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599897; x=1798204697;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRpmErrj4+wJV3ZQzCoSNyz4WJWpjH9l6tWMaX8zchY=;
        b=O4oDT14ZxVafnUvN/otTqyPuXXKP9a4Q/xxCOe+nTOgJB7H8Db2fwJLrdl4ZLkHxDc
         WPgY6yOdUkNAxdQK7NGCBMq5/QU5hcogkLiPDiYYx9gEP4NplM8l2ziFUG4UgOvqljU/
         A3HwJtvQZuTqbOSdRnnB4faYe2WdQkexwGVd3xug2I8u6Ujk/8A9lDzB36EFoxmB+PQN
         qs1asiBGEO+Wte+hCDLCmV6S6ptDfnqWgfcJ5IjYOVvjDHqGUbDSNySBBeYa2MsVNefn
         UdBL9Wjzx2yEpkZ6cYV1M+Nt4w5E+C1PEkGgbpWOKbiMmcKpwKjzkg4AzaCAirinTAis
         yxNw==
X-Forwarded-Encrypted: i=1; AL+hErG+/5X4TVU65QoCbzGg6n4J7O2oMHtdRbkKA6LwC2QhWoA9UdlSimE9IkoToVy+QejytWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH84KuyBuebcOS3KEQjZXqFT1xuXg+5czIMAllNjvyg2uDqCGCR
	jQJs8dHE+DDduvq+1aX9Y+Hr3Ky2ekskQpbdd8qwKLsYH4GFZ7+uV34s2EY98z4yszazo8DAlpE
	smXszuOanQllXRye77xouGUTB4UdBwCHLUVHKBr0foWlrkHMDIYp2RPI4w2Dr5dlH8tnhBe6xJk
	SiTipm0eiZhdlv2Yd5hCQ3VGmKuI8NuNwSxBf3Etrzlkg5
X-Gm-Gg: AZFdTZcDMclvhM+4EBpLXj4m367nvut3LOSiOInGwl1kudnE85gYjqsD9994vTZnnjm
	/xLOImj2SWDVsQTH7GUCVfrvEon4VsvUr6k0yDfAR2ysCXySHz8xqguxlK2jHpeabCsJiptHj36
	Gdg8X1wy4X1vddm1eC2hF9i3Kgyzt8Niy2671ROZIsRRiwVbweDZoBBCsFA5DJlGUA4Fys2re4g
	QffSxt1hhWupHMZVVPIYhwmroheMeFvrEN5w4ZJQ7poyE0qvyotAjodZmx8/nQfqfwf5CQchDRj
	TgB+540+RmltCWHYECaTAhpZA9JdoETqqon4RCJBP+DMFk+lvcue/cI+yfyqa3X9oWkUxqe99pq
	D1u9T
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id a92af1059eb24-1bc08bcaa1fmr5055385c88.14.1797599897134;
        Fri, 18 Dec 2026 05:18:17 -0800 (PST)
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id
 a92af1059eb24-1bc08bcaa1fmr5055335c88.14.1797599896600; Fri, 18 Dec 2026
 05:18:16 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143152.1367868-1-poros@redhat.com> <20261209143152.1367868-2-poros@redhat.com>
In-Reply-To: <20261209143152.1367868-2-poros@redhat.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:18:04 +0800
X-Gm-Features: Aa3M54rF443CxrAYC9Gc_KwT-W7ta0RwHgmjWz9PKQ9FCawH2cqwVjtRr12GOZM
Message-ID: <CAJ6xRxWzvrpP4UzePG76rkKC62=wVEoj=YRQzBjJ-BxQCsd6aw@mail.gmail.com>
Subject: Re: [PATCH net v3 01/10] ice: replay UDP tunnel ports after a core or
 global reset
To: Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Henry Tieman <henry.w.tieman@intel.com>, 
	Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>, 
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>, Jesse Brandeburg <jbrandeb@kernel.org>, 
	Preethi Banala <preethi.banala@intel.com>, Kiran Patil <kiran.patil@intel.com>, 
	Dan Nowlin <dan.nowlin@intel.com>, Stephen Hemminger <stephen@networkplumber.org>, 
	intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>, 
	Ivan Vecera <ivecera@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:32=E2=80=AFPM Petr Oros <poros@redhat.com> wrote:
>
> A CORER, GLOBR or EMPR reloads the DDP package in ice_rebuild() and
> ice_init_pkg_hints() clears hw->tnl, so every offloaded VXLAN and GENEVE
> port is gone from both the boost TCAM and the driver table. The
> udp_tunnel_nic core is never told about it and still considers the ports
> programmed, so the Rx tunnel offloads silently stop working after the
> reset. With VXLAN port 4789 offloaded, 64 flows that differ only in the
> inner headers are spread over all six Rx queues of the test port by
> RSS, after a CORER they all land in a single queue, the same as without
> the port. Removing the port later trips the WARN_ON() in
> ice_destroy_tunnel() because its table entry is no longer valid:
>
>   WARNING: ice_flex_pipe.c:524 at ice_udp_tunnel_unset_port+0x56/0x280 [i=
ce]
>   ice 0000:04:00.3 enp4s0f3np3: Error removing UDP tunnel - -5
>   ice 0000:04:00.3 enp4s0f3np3: UDP tunnel port sync failed port 4789 typ=
e vxlan: -5
>
> Call udp_tunnel_nic_reset_ntf() once the main VSI is rebuilt so the core
> programs the ports again. A PF reset keeps the package and the table, so
> it is left alone, and so is a PF that fell back to Safe Mode because the
> package reload failed.
>
> Take rtnl_lock around the call, as i40e_rebuild() does. It keeps the
> udp_tunnel_nic state of the netdev from being freed by a concurrent
> unregistration, and kernels before commit 1ead7501094c ("udp_tunnel:
> remove rtnl_lock dependency") need it for the port table as well.
> The netdev is looked up only once RTNL is held, because it can be
> unregistered and released while the rebuild waits for the lock.
>
> i40e fixed the same problem in commit 1f190d936948 ("i40e: Reprogram
> port offloads after reset").
>
> Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads")
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v3:
> - take rtnl_lock around udp_tunnel_nic_reset_ntf(). It protects the
>   udp_tunnel_nic state against a concurrent unregistration of the
>   netdev, and kernels before commit 1ead7501094c ("udp_tunnel: remove
>   rtnl_lock dependency") require it
> - look the netdev up only once RTNL is held, it can be unregistered
>   and released while the rebuild waits for the lock
> - skip the replay when the PF is in Safe Mode
> - commit message updated to match
> - dropped the Tested-by and Reviewed-by tags because the code changed
>
> v2: https://lore.kernel.org/all/20261207102028.1027184-2-poros@redhat.com=
/
> v1: https://lore.kernel.org/all/20261002130752.2597259-2-poros@redhat.com=
/
> ---
>  drivers/net/ethernet/intel/ice/ice_main.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
>
> diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethe=
rnet/intel/ice/ice_main.c
> index 9644b25e793557..536251abb84e05 100644
> --- a/drivers/net/ethernet/intel/ice/ice_main.c
> +++ b/drivers/net/ethernet/intel/ice/ice_main.c
> @@ -7802,6 +7802,19 @@ static void ice_rebuild(struct ice_pf *pf, enum ic=
e_reset_req reset_type)
>         if (vsi && vsi->netdev)
>                 netif_device_attach(vsi->netdev);
>
> +       if (vsi && reset_type !=3D ICE_RESET_PFR && !ice_is_safe_mode(pf)=
) {
> +               struct net_device *netdev;
> +
> +               /* The netdev can be unregistered while this waits for RT=
NL,
> +                * so look it up only once the lock is held.
> +                */
> +               rtnl_lock();
> +               netdev =3D vsi->netdev;
> +               if (netdev)
> +                       udp_tunnel_nic_reset_ntf(netdev);
> +               rtnl_unlock();
> +       }
> +

Hi Petr,

your patch and mine overlap =E2=80=94 Przemek suggested we agree on one cal=
l
site for all reset types.
May I ask to carry the replay in my series:
my v4 in that thread reworks the same spot in ice_rebuild(), and
the rework needs it =E2=80=94 the replay has to run right after the package
section, before the PF VSI rebuild.
I will split it into a new patch in v5.

https://lore.kernel.org/all/20261208080908.109246-1-aaron.ma@canonical.com/

Resend as text mode only, sorry.

Thanks,
Aaron

>         ice_update_pf_netdev_link(pf);
>
>         /* tell the firmware we are up */
> --
> 2.56.1
>
