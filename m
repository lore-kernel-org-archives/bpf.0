Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797502208;
	b=uMZ0Osi/O03xD34rCumIyRIYPOUKKoGMN9373e2j78Q4hwpQfYOSlCua87APsogL6MIH
	 /int/dDv2xGorpjVUCv0a3pNJilNFpUkr+xS4e4IFoprj/p2AlepRSBz1Qt2StCwa1yds
	 Cmro+5eraIoZ8oWYISmwTbUPmAFeeX/vPxi13ZW+VKPbUXYr+u7mnqpuJUaA9m/UyXIUd
	 8BP9Q5In/JJzse02a20UXs2JilMGOQ1hX3iID/cRVfmTllA96xpJokTzN6/SInXAEGVAR
	 jqjn2tW5FZUSBCqRbuIDD8TaXivAzUAGAP5UuIapNWV2ZDWXxPUFTUAJISWA8Whol5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
	b=ZsScY0Lf03MsE8UBxvvjsFYOCSj3bqOdu38gVUNCid34SeIFE2Uxl1lwsmEAdsVzqi3U
	 zcnCHQP/UyfvAUY2prelcUssYpn5qP2xfohdViuFUDJ5EfVhRD+hGyn0dUx2t7WDUxQM/
	 NlEGsttgros67Xt/ydsTfNmSrC3m8oKrGIOhtRMXwTECpaiH21r1a6dHtcagSg2KjeUBK
	 /JiVHLezaTCW2/HlIRVo/bOc0xp/dQ5XOobcZY4LBCd7LfrwWhgCmUK59nF0UVu0VnoTT
	 XuQUAZkvGilNko4aWRohrhgp9yFKwPGvyO6iZLJUwDzvJZ1GTzDlTMTi7zO+fIJwV6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20098606A683
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20098606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tccp6QC+
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4cd576f2aso4206857b3.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797502207; cv=none;
        d=google.com; s=arc-20260327;
        b=B24k2STcbV2tQUN7RvpBz229g9IzKatEe/48IptxVM06MPGNDQdUTL8T0YjQhCu9oZ
         rgeWLv28R539LDxLSnYu0Q/xuZhmNp7CN5shqdJnF8yrXFof8IHkUDMBNh1dOBJInzoL
         he0uBAMshNhniTZfJWaUEjSOSW0ytHP36VsZ63OGToWWyN7YalTfEqhPeQvX0V9DDXVu
         udZxDbjiuuqY43xIPuDrMyNf3bq8l8BYqz5hzk0xT4lAbpX8BYCx0oC30wd9s/OSm2Mw
         gp//wgcO0pd4CZn0jYM3ohFoov2N4ugGDcOBGbhnEet9z46o8XcytV2FxgT847qiUd7A
         soCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        fh=gEU8QoYF8JXCULiKK4oplh6+cgWVdBfPsH+mNeyh55U=;
        b=XpmIZM+gKRg3HRwPpA+UasUsfBw9O89BYLvpeLiG3eNQ/eJcqTXHj/ac44UrbXXFEc
         Sh+FrIHU1+BtNzbshZLsELxpDoPXdm3fzyC4OG2NNNSB5latAjJTcI5ox02nvtitq0n/
         NqlM8loboZS4886Bu1Zl+yv1t6uYQU0o2JZ43PtmZwgZytHRD7mezPeHsaIovfPlSSRs
         hZCk5Bpj6VouFhXen49S/eEG/+L8UF0E336w6gRVqYGAcnD+x4Ini7IVus92FdRiid6U
         EKrMjyHRvw3k/Mpr/BeLG5w8uS+5BfuHHkou2LIAZ3AtbtBecKaDL7zRaz5Mmp+qaQGN
         3MGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502207; x=1798107007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=Tccp6QC+1uxFkcvrJ54maPuokzqbJCqgGOooj4oZopRr05QRrK/FjP8QvzFBLiZOoN
         oB/giblj8RmWM8A8F27ttGXXL0iCsfVFf0MJRuVfwKpG3H17vrULOgmpTiJSiMl+Ypfb
         ltp69zm5Rj9E9fTWF8x2ovDbksWxWB5v/+AY0E5JCzrv0igHPYXDbk9225ILED+kgfnS
         BfSi/Gf/tJtoeefjhUkQz29mmsCp+MRn75OO4mcVDq/nYgkSmgorULmx5ipiQFFH8p4J
         gLky9eetw4aJoaZIucSVvk7Wik/bX3k1UBLuaO6lhNGB56HK+Ol42+3DbFp1+geXVCnp
         8ZZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502207; x=1798107007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fr+NDKdrr1gyTycghawJ3Zg1s6Z6CJA7juO0VUUL3Xo=;
        b=qvrsrd1ZsqsGWQXmZu2Xq5Xfx112kAP52hTuiz6xnvcUsqSql1wqn6vlcufvHDA+/K
         rKOB5reNuO+SvofIhSGdh5wZUsglCaEgk13Vkxgy+OgpEquE4r1egpGJ/BQFett5/Lmy
         Sfv1F7AVRID9zGaf7zX5UDtbcZO4//neIOhOhha/lDV+G+htGNiJUJ0cF7JNqpOLH6Z2
         q2wZ/gjOD192kEANu8y9ZG0cAaFkSrah9H2/KAAl5l7nqdpTYQ2xEJ03sLirwQuDfLT4
         00bhGRTtl+L456N4gJnB7XxrhcRYGOStVyqhD2bdobsN++GUsMsY1hw/VU7veKqrlZ+p
         +ONg==
X-Forwarded-Encrypted: i=1; AL+hErHCZ/fTHqRscHcPI35PURdNnbDR/T5IZP5gZA6GOb4I97M0Ej1F88F9Nc+7w1JrrNCPZNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSWU1YxDJOFwry8t8cKytYbneF2szFjhPHZM8dc89OrC4US72
	vIv49Y9yTKgNSXwCzguPRgfDNQJylTrt13GSG982/luRww48yYWDhu7WAPyU30XMtDJerEhtO6r
	nUEO7zBWSqaW+zcqU+HXDr1WSUzC+emk=
X-Gm-Gg: AZFdTZf8hm6hjMNdjy++JvBviDwWWBZYUT95qfQxzSO4XLxgkogdnY/MF6fxW2hbFE3
	V/nIkNcKJW90PhRKyHVRr48ZjthcVblvJ3gSxEysv6TTwpO+nb/8fX8GY2M7bBTJX/AdwUdcJNj
	QGhXQ6twnpISl6p4ZvyzD+8qXiviLqjs+5KM3wQ7MlsRaAYRf70mN4zpqzuiDQ824Wk16ktPTkD
	tSmmxtJPczPJe5FeMH1QLhWV4GeupeN8e9W4CGuD299EK/NKaQI9jhLifvnJaJTCJjJR9eAxpOn
	cpega5X5H9iqr7kxiS80px//Fe3LafLTWoowtDSW2gR36IPX12ixXRd2wPmKlo2XoYxsYo41t1p
	Bqhvh8twtLM6ys4f/vXXTIE6zTD1x9kganuq20fbueqsBMn+sawRl9AJmKGB/TsLwJe+6S76KVg
	ooJUvYgahFZi/LNRp3Xx+ME0YkRdG9aKtLaapt
X-Received: by 2002:a05:690c:e3e2:b0:8b4:deb1:4b19 with SMTP id
 00721157ae682-8b7d88cfb15mr4296457b3.7.1797502206897; Thu, 17 Dec 2026
 02:10:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
 <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
In-Reply-To: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 17 Dec 2026 18:09:29 +0800
X-Gm-Features: Aa3M54pMsTnZ1MN4GIrw9jhXAmVYCOrllEsJSzrIavm7eiha-FtugwNVryNh22o
Message-ID: <CANgPUi2uD9SnDWVg5d7=PL7FO0nBBr7yWkZm5tT5HeBt63wPtA@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:42=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com>=
 wrote:
> >
> > On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@goog=
le.com> wrote:
> > >
> > > netdev-bot+sashiko@ wrote:
> > > > Thank you for your contribution! Sashiko AI review found 1 potentia=
l
> > > > issue(s) to consider.
> > > >
> > > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > > >
> > > > If you believe none of the issues are legitimate, please reply to e=
ach
> > > > issue of Medium severity or higher and explain why the AI is wrong.
> > > > If any of them are legitimate and you plan to respin, please let pa=
tchwork
> > > > know by including "pw-bot: cr" as a separate line at the end of you=
r reply
> > > > (one such reply per series is enough).
> > > >
> > > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > > >
> > > > --
> > > >
> > > > net: move security_sk_clone() out of sock_copy()
> > > >
> > > > This patch takes the security_sk_clone() call out of sock_copy(). T=
he
> > > > call now happens once the new socket is initialized, in
> > > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock().=
 The
> > > > goal is to stop a BPF LSM program from creating sk storage on a
> > > > half-initialized clone, because sk_clone() later orphans that stora=
ge.
> > > >
> > > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > > --- a/net/core/sock.c
> > > > > +++ b/net/core/sock.c
> > > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, con=
st struct sock *osk)
> > > > >
> > > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > > >     nsk->sk_security =3D sptr;
> > > > > -   security_sk_clone(osk, nsk);
> > > > >  #endif
> > > > >  }
> > > >
> > > > [Severity: High]
> > > > This moves the sk_clone_security hook. Can the same use-after-free =
still
> > > > be reached through lsm/sk_alloc_security on the clone path?
> > >
> > > Please respond to or address the sashiko finding.
> >
> > Sorry for the late reply.
> >
> > In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> > blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> > https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPj=
hpUkFV0=3D1QQ@mail.gmail.com/
>
> Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)
>
> Since sk_storage_get() has never worked on the hooks, no reason
> to support it unless there arises a real use case.
>
> >
> > sk_alloc_security and sk_free_security are already in
> > untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> > bpf_sk_storage_get/delete for untrusted LSM hooks in
> > bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
> >
> > Thanks,
> > Weiming Shi

Got it, thanks for clarifying. I'll drop this net patch and send a bpf
series rejecting bpf_sk_storage_get/delete on untrusted LSM hooks
(including sk_clone_security) and on sk_clone() tracing hooks.

Thanks,
Weiming

pw-bot: cr
