Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797309347;
	b=s59pCwgel3Bl89XRxpaSy+/UEdG789P9mMCkcviA8fnruN4ZUovKwJnn//SGtIeb4Hsf
	 udk4wxFOQ5xMSVX64f0BOjxzOT5VlScD/kzdMDG1ILfddYpm/wZtk8wLEmMWNNGaT7ocV
	 GugX7YIQK7EmVTKqzmeA1zSQcEo59bzx8lXmocJqyxIkaeKkiYs/RBiJSX5fY1sh5oVfJ
	 lomrRkv44LoFPAf65mrLV5Uhp3epjfIgf7VKPBPgYcI2ewWWu4OswjlRnQmsCPPkDHI+z
	 w1Aj8r5c9T2sHYculLV4ydnQi5yBGTh/ZRSGAnAOB60eI+QlWQUnpsz8cQzgNDYjEww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
	b=Bsitndte55R4vkAWIpZlJvNRUxbJc3UY9OrheWQWC7eO1taG4UKZtbLg4GSvK4Eq9+Qa
	 vijC0EvcaXb85r2nk40aiQebI7kjWGDYT3nTuiKww0Q8S9c5wxiZechr7E0QSRvEEpPBW
	 EPdDTjF44N+/UrikxXfBfna0tZR9SsMwu0+alvtf5wJODVEHuz6fIwrzg/BuYxle92H65
	 A0I/igCvGwn0xI+sNww91hgmgneOFaG8tohFQli+f8/5nqW4kcq1DjLOzAEpZ/eMPm3C4
	 gE+JiIWYZAUT3i5R48MdhOQpi+Vw3fJn2tsBpHBkY90M3oi0E3nkO80qoBnDoh77lJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9jovpBc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F39606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 04:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N9jovpBc
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b315dd057bso2430747b3.1
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 20:35:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797309346; cv=none;
        d=google.com; s=arc-20260327;
        b=lTYjvMBq0UkgqBhJONUzdzCBa3AZru/2KQY9BXkEXxniHwMTTmarEoFSaWfl/KLq7i
         z637wWWTMk/YPDnKf6uQLCru6rDLhi5aGaAiI7P8uoAGpxm/Zp0AQvZzs4igpKyFxIkl
         mC6XzJ9qvZMJ8EcdCGVwbFCc9DdvOxrNx1vuS7k+/4llTKJR4ezNQEgnSl3n4UfEaW9r
         YZc9XhdQB9Z3faGxaAjw7Bdy4oxTKvlP6UVFcPC7zv0EQYN7moqeO7PF7MxsviGC4caG
         P8XLct66h+HooEBSeVzrWf0ja9wteLHwnjfIGbcYGgZxLNKka6+Ogeh6oy5/gtou7qfP
         5//Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        fh=ln64A/+4rlrqqw+DlcRJtjT9wHL1EzwlKZiDItWvdwQ=;
        b=RA7CVC8bAmv+YLPffLEIYYC/MeFKXN8i+NyNrUaJFAo1wqEX8BFonvyM9fa9HaQlZp
         HIt5iQ5d2k2tbbdh3ivk5HWPHg3YiPaZqmyTWqe6UYqd5PSyxFtP/wtuvi+eakL9fuYA
         J3lq3Pgq8/jgvCcdUA68sxRQjls/6Qnm33n9ZEKGQhSljjbjzYQwGJsdjQaGcRHwI97i
         H8v4eiUlLyazpBRlPDUi9o4aOliPaw8pMy70rHyxz67VQb4rtZJ74J1RmQtizcg/nF6M
         NgDBxrtHf6iVjB/JaazYUw5o8qWmbILixinWa/e2q6lKrWADZqsFBuSEfvQi6A4DUoX9
         zdjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309346; x=1797914146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=N9jovpBct71JQfVdqjbPzy51uAzCJ998IADNRnaSXEfuy6HuDXO9yaTAeGaZrQInRk
         pVma/qMl0+895V+Jnil4ZGio60X7vi6oEKcWjOTw1k1atZZ2/N6djWq+uwmTFwZK6Rce
         iqHonFWlsZKnPYzM85Km3E7KPM2M4wVIDdMnoZ5buqFhA5g5I1RxBcEBGL1DSO+2Cz9K
         iDmN3DdZ2n+yT1Ce/7iQxi9J52vqkDr3EHU7v5zOrxIeaYEU1rLueZcg4VZpYjD9OnH+
         EJQAWX2N2+6UIW72paMyFkfanhJhvpZr6+iGvYx6eFnGF20y4VOx8EP/+FinsH2rNGc6
         oYIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309346; x=1797914146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q7KuODFwSP/4ADDFPCT3V5vdAELQV50amJN/iAtSxTo=;
        b=1KwT7ec5lr3qHF9KWM3pn57pszY/+/VdBg7zsN12nQeV0Wk/pbVG1coZCaCD+Y8O+F
         go66axbN0Dm8Qnef41NRv9AMysBRolcoCHi59khFwzrs55wP3vYROnxEkFLkznrMqXNW
         WEUOc9Qxl8zom00Hso/V0VBpSCMP/tHGK5/5czjEjxoWfzFusMTj3e+snIcQ5FQKj8wx
         a9xJVTGqFYk1l1U4/FG8k1Lntq95zGo+90svV6wRUnkkFBg4dktKc3++F6QZSC7N7e6x
         wjc2Y3A4D0ouCIO7Lszww8/NO2WjZcmV9pDVhfwKfu9mgiwEGnigHF12PEGGjpPbMEo2
         0UpA==
X-Forwarded-Encrypted: i=1; AL+hErGuKa+PhcTtj2khGZgoOun+ejQdsRVSL3dRHzHy3yrIdeuizICmsGTs9aUgVZR2Ogl722k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHknOCUq8Jtqb2K3uZ4E3+E8MWx3yvBcMmgU1CDSBsIbKJ2Ca3Q
	hS6E+NCu4HjfeoRo3usjtybOH/OmfbRFyHlShIf33vhjZWAPbH1PlHpCIm2GtHMje3qWRLzh/Hj
	epoVSNzdz2KPl0SzB6vuEv2YkgkcUtXE=
X-Gm-Gg: AZFdTZeRtLVO345fGC97oVAAW4AexE0M4IJXw9C0RSP1+wIr4TO/X4CHOzASgEfq/m1
	8A2aqSp+1AhvFMiP0lVqzZHuBNglw74qbDIph6TNSoQrFELQjtkNIUdOSuuzj/3GsKjwrh2Y+li
	Xexwop2UnMv3z7DJM25gruH6Z760bfHDk7n0LULH1xEevM4UE9rdEcXbw6cyjlly2LOtmFAI8WC
	SLoah37iE+koYJdiTy7JYMMjEjXldPecJO3PI83k8MNeG9Wi4KrgCXshrc9182+USWHOKwUG9s3
	f/CybnAWM0/klPBXORgVNRyqJq4pkdYRheLR+wtP37JH4+cVGrq+O+AXBfaieczdbW+xda6VWQ/
	ZYA0Y8rY9WFmuMsRur27P06eI/l8IjQozbVud1P0UE8PAUynvAjFWrwzndH0WvXLTjB9iuOU+2t
	XyKlzl+/j7iLcqPQ==
X-Received: by 2002:a05:690c:38b:b0:8a8:6a39:37e0 with SMTP id
 00721157ae682-8b777580053mr44494647b3.42.1797309345740; Mon, 14 Dec 2026
 20:35:45 -0800 (PST)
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
 <willemb.2173878dbfddf@google.com>
In-Reply-To: <willemb.2173878dbfddf@google.com>
From: Weiming Shi <bestswngs@gmail.com>
Date: Tue, 15 Dec 2026 12:35:09 +0800
X-Gm-Features: Aa3M54pldJlrnQwomFzWcRhXoX0uAJP7bbsFkY2ReatRnAEJLuuLu_sKjCdb4Yg
Message-ID: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google.c=
om> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The patch moves only the lsm/sk_clone_security call site.
> >
> > --
> >
> > net: move security_sk_clone() out of sock_copy()
> >
> > This patch takes the security_sk_clone() call out of sock_copy(). The
> > call now happens once the new socket is initialized, in
> > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). The
> > goal is to stop a BPF LSM program from creating sk storage on a
> > half-initialized clone, because sk_clone() later orphans that storage.
> >
> > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > index 5ed63d2d8976f..71096e2700317 100644
> > > --- a/net/core/sock.c
> > > +++ b/net/core/sock.c
> > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const s=
truct sock *osk)
> > >
> > >  #ifdef CONFIG_SECURITY_NETWORK
> > >     nsk->sk_security =3D sptr;
> > > -   security_sk_clone(osk, nsk);
> > >  #endif
> > >  }
> >
> > [Severity: High]
> > This moves the sk_clone_security hook. Can the same use-after-free stil=
l
> > be reached through lsm/sk_alloc_security on the clone path?
>
> Please respond to or address the sashiko finding.

Sorry for the late reply.

In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
blocking bpf_sk_storage_get() from those hooks in the verifier instead:
https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUk=
FV0=3D1QQ@mail.gmail.com/

sk_alloc_security and sk_free_security are already in
untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
bpf_sk_storage_get/delete for untrusted LSM hooks in
bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.

Thanks,
Weiming Shi
