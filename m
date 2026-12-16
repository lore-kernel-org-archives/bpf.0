Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385332;
	b=VTMe+lm9pf3J+i+6xSjKol+bI/eNttoLZgBogU2iP9Ga+PIQEQ8Tvv6mCHZEnrRmaNA2
	 vbUfiYhgW4K+A2Nag583m4JGgrvy5i7d7pD7MP9cJXZLNJ1GHV/HAlSbodEG1WbMT6akB
	 AP5nK6rfL0eHfUZqO0Rfz95Vcf7FdpuVK8TXDlNpS0sUJ/peoiqmapGW9lLMKn/8wdy5o
	 6DA94U9Zszeqj04mCHcOZX0gQppwXDQf023i1ZFpkkM2eW4gpyqSSYWibnlCfET3Fi3Dj
	 wp3HIDYvOhGiCwxSTs17heL4hlkLuA15gl44xkx8z0EqGMyrK9ZmOc6gXAN34RkHOWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
	b=LcrN8jxPl25pX65AQbGpokgSAfrW3HlHLIgjwRbrv3vnILjuESBkCQhcTMy6qzff3ypA
	 6Fmuq9t/j/q/aoFGBPhWtx6h/wKhu5UtZ4q7vLY2TsLSj7EjRC9qfpdv7woGiak/TNTYm
	 bqCPqJaI66rXMDvjrYGj4jpsg5sfH5JsQ1QjEd5ZlcOjROopoEkH7wGcJlBek2hmI1mCB
	 VU/MbzoNp4/3LYJYwIbvFq1mD5RPC/GRQmue0xV2jz7piRHYHb6ZrUA1RHA+sWe9HW7IO
	 FoGVyLXJe2U9Up1p5oNFCrPsie47XYUzVw8mayQhCVkNC/d6nxoBK2gPVxytaZC2yvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC4D606A6A5
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC4D606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1879093c88.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797385328; cv=none;
        d=google.com; s=arc-20260327;
        b=XnnV4oxRtUYiTnaDz5jg/f/OwOyWrk1beAYiUEQOSJXsw5tzBRkoEM7sLlaza29ecq
         lwfsyHKMzWu0UXkrKaE+zoasFLK9JxL5D0Uoh4eeUcqsyrt5bEVBzMk4lJzD8habvs4p
         iFc9zhxiGLBAPSICPrNgpOrOFPrrpwf5sF+gme597XGqFWwrPMrb1vLx8Yj8s/dj7Dh3
         efbkTDtITrq6kzgawIFlOR5zCz+zmGWtkEJpMjQs/Z41D8l54bZq4GLulcTq/09rY1Dc
         F25L1JO2ygFtzOpW7k+GtBiDp2meSNXufwZwO0xNx09+P+OcjLSlHcYjr0P/0IXlGy9b
         5YNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        fh=3YoVC8JLBDdO59oYmmhZNkhYUEUlvPePUjJYSkZ00wc=;
        b=RheXBfqsDZZTl20kjngX8Oe8TpQDTZKYDrsBzdFTA5ECchUFOX3/8Tc0omzdBPuTzf
         5zte6qmksXnJY+13MgxYMU4mC06K4ib0pSDXPxbuAzWe8T2s/5CnJvYu4KjZmjYYkgrq
         P3Mh7Hyf+cbAFeBUNfSbDTr6RfRnTBpzIthQ4SiDFxCbmM4YoGqRe4MXKQWfvD7R+p9k
         y5t2DC0f/rjqUpSqG7mjZ/N6B0+kffGBXV8hRvcJf3+x+9FGitipsHbfY0w66F0cw1es
         NRGxtmKrN6C9ls371bzE8Pe+bsuooBaMNDhED8pwLH3HlnpCADEWMky5Eq04NVfLNUFu
         z5/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385328; x=1797990128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=SnaWBPE4etOZVU94R3BE5owS6529nQC3GOMesZ3zuLXvZQiYfBtksRfmR5xFup0Le4
         iMRkjz5riQc6af2k2EYqOMSPCiwGGHJFNvJHNvSJYyzoBx3eIQJ5UFJ6d+3JneYuWM53
         5ritT667wbJ43yVW0aKLklZW0WKPZUVeF9dqg1+loS5dZ9Q0kTT3JKLNZvb1ubGS6tRG
         b4rKk6GkEfSDoUnE/2bQzmGcGjO50R/jM9prbsENeIy+LQ9RfniL6cCOxraiddlizUKZ
         0tzTDKaSYbOS78DR8hLhz+1N7S0Q+QFcf5TTm2JT2v063YT8FFWLsT8Fhz4ydH+tDPCP
         +rUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385328; x=1797990128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=Ppe8eYC3gdy3D9NU4CpxtAhhJ2yO8KQSScHm8o9VppFXvWprRSIWqVS8t3R7jNcxsk
         0RZICnVvMPewlXsoGL0+zSaJezwJajfHVYFl3t8BqZK7k1LmepqyX04PlKASBATrsR9e
         yxosCK87SLRwJCUMgzH2+unf3B53EFrD5vOE6YILqs1E/39OYfw9ijO+K+BPTZwtjDvl
         gybo5thsmcz6BYNFXB8EOhB6zi0EJinQTGH8T70eFZR2sFNe0NBOfAOWOExexGMW9Dk7
         vH2lo1NpjoGxyQrRTcxQX4eqcFUEbyj/wsxD6b59TcgikG2IwSys5E+52/vOI0HTqbEo
         7FmQ==
X-Forwarded-Encrypted: i=1; AL+hErFwbN5doJvOxJWHAjtTq7QT9z1u2gOnmnRO24zV2bKQNLukA0sbjMoj2a/VMDqJ25HP+kQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXbCy0J05HuPuX9r8HdXjp9qA0lXOSyZeZylZJrGyM2QT3GFEy
	dMfvvNNh7CJp0rafUMBfmN/ZXg2ooNs/VMfhOkaAWDehA2RD+Yq1sTZ5zZSF+PlX4B/8SipW9TZ
	sTDzbeGlXKw2jgcYbTPzLl3/74Phvp1xJI/FQkRnM
X-Gm-Gg: AZFdTZdVg4RJJUHhn4NOVpL0C8kvhbMAJIbdH0DJNIJUMyVvXWVBEsaLAdHBdhaxiYs
	1KX2LahSUFwU9hUa7ezePzFn0bJKulD8VHRnT29uK8ny+G3/oLJlv+uNGfyzJ7o/mpsJ+E38bl2
	xna+kZ3byuJdTL0QAAuMN761jTnq4vwZJkbBmAjJrhKOndGFgtNRo8ofY2rZQ66RknDTly/RIJL
	lLIlVALgs6rqun0+BAx0DEVcmcPaYIFdhznMXMpI2qXI87V7I+RoRU+2a1xMnliS7EFx2kr8p2U
	sM4x/rxSW+dPMsCL4a8N2dFkuYp38XrlDZimucgkvmlZaHbky/D8aQBGHluOgU6JniFXXTLuV8R
	b4aBS3ti0Rs6+Q37ssia0BTqpgsw3dFyEFHip5aCsPIeb1+web1kWvVESYAaGEJcq+9B88Ggf00
	Wnz1r//gPRTzyFTSBss9xZrJ9XQiqdByo/dnW4U4K6B7/GTgtXezQoWM9ly0yP316BQXQYMgBBV
	WrBsFCbwMSHNBfLUNfwydO5H7vDxso=
X-Received: by 2002:a05:701a:cb8d:10b0:1b6:1ee8:4460 with SMTP id
 a92af1059eb24-1b8eaf7073dmr617477c88.9.1797385327151; Tue, 15 Dec 2026
 17:42:07 -0800 (PST)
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
In-Reply-To: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 17:41:55 -0800
X-Gm-Features: Aa3M54qQ-srwkFBuypkbOQ0ktK3lHbXT7DawZpwg2XpklE34VbQ4U2cRbO4n2F0
Message-ID: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Weiming Shi <bestswngs@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com> w=
rote:
>
> On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google=
.com> wrote:
> >
> > netdev-bot+sashiko@ wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > >
> > > --
> > >
> > > net: move security_sk_clone() out of sock_copy()
> > >
> > > This patch takes the security_sk_clone() call out of sock_copy(). The
> > > call now happens once the new socket is initialized, in
> > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). T=
he
> > > goal is to stop a BPF LSM program from creating sk storage on a
> > > half-initialized clone, because sk_clone() later orphans that storage=
.
> > >
> > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > --- a/net/core/sock.c
> > > > +++ b/net/core/sock.c
> > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const=
 struct sock *osk)
> > > >
> > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > >     nsk->sk_security =3D sptr;
> > > > -   security_sk_clone(osk, nsk);
> > > >  #endif
> > > >  }
> > >
> > > [Severity: High]
> > > This moves the sk_clone_security hook. Can the same use-after-free st=
ill
> > > be reached through lsm/sk_alloc_security on the clone path?
> >
> > Please respond to or address the sashiko finding.
>
> Sorry for the late reply.
>
> In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhp=
UkFV0=3D1QQ@mail.gmail.com/

Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)

Since sk_storage_get() has never worked on the hooks, no reason
to support it unless there arises a real use case.

>
> sk_alloc_security and sk_free_security are already in
> untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> bpf_sk_storage_get/delete for untrusted LSM hooks in
> bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
>
> Thanks,
> Weiming Shi
