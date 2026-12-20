Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751530;
	b=wn5ccSuBlJzps8UKkMjvEmQX8Uxa+Z/5Y0Lb2ahRswIdfdMVuKawJycp9cldPaBaOnsb
	 fpSyxzXbA2icEorjBdwjyfWYstMsVU2TGroUHFzq3rA8kahNe0xRmNKGnJZD78W2nIAMF
	 rRMYM6PVk0CAqErf2tbwzWc0Y2JIp/eTEMprgTVu36uQevmDGoq3KIAzBUKUAYlr/G2VJ
	 mYmK/RRADSmbCaxEKv9sJx4Wq53va0LeIsUu+ykKLjqpHciUt6O/RyX+ouxKUSFcUtOAQ
	 9XPhL/bfzaC1whewvC6Fg4yjEBCzKT3sOImCtg7QTor/uDkqY3cnbEqzPLWZ9I/PrWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
	b=q0J9Mo7cqf9eI+7GaLFFeygGoTbl4HYLGNLWZaZsz3ggfEapCh0M1gkICySfGhf76UiB
	 HaU/HjrobN2QwknFmnT9qfMU4UtDRLsgatKur42/1K0BE5WKqMUDpmESZpDdlP2BpvKgL
	 GI9/cjfCCWLeA6LaeTFSL2B2/RFwPiSV4YDqXdLIot+x1tt3dOAwlcl2zRb3EcpRmI1g8
	 4EwNNlSMV3JFt05zqjnqPtDJbUxYcbQY8ptL37KHdEqAVm5P8/Tu2RovX6/4Iu5psxwvA
	 rmbAKz84DNmXD/EikUmWh/d+Hs6hiFkRLxPqCF5v+7UxjTuBw/6xjZSBhUlES8tTTyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20082606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 07:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20082606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSTqkycv
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b4d009162bso7784407b3.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 23:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751529; cv=none;
        d=google.com; s=arc-20260327;
        b=X7CTw+lXzvIXRIW5lCsUwURWA/Vx7jA8BYs7d9OVVAVLxpStGSLQQFjIW5TgbC+Utc
         6LU+iaLFFLVvXdI/yzrWPUjinkxpYFJJD0m/HJMMYUsApaHPd7YY1HbFwpxbgvSBb4Xv
         lLmaGbx4UXgO8VxjoYw01HNIXDyPIXFf/vBl29ZNL3WCo6Tg1xesg066NSbu/6Eaap6q
         M2/GNiy6YLvfXxj1ox84iipQ+0ZtaQPJ3OkooPxWuxnp+EsQosB1mcRfjQxXxxwAai+d
         biZCEv0/i3XF6iNCbjQYkcR8p6ArgHUiy5L0hHrbAlr+JsL9LnctxAvB61Yq1aEUS7rv
         it0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        fh=Wx3xPdPp6S04aCtoERH03EKxanh4potto5cP9T96x8I=;
        b=WbBmOfx7DUc7meJ0gBRW+eTskCWPsrNgmSEysNQ76qAulOP0uV5vTkoDMccShSMGpM
         xL3Rad4U1XafbwTfSrHU8VlDgQWYjPlQMsvy7gItaZHFUvcSOHVTHwpT5A2PqUeufGJH
         9slIjLT7H0w974KOWV9R+ruofiqouR+8m7gcnhGx7ONzo+5MjSW8TqgD5UtfYsAr0gGC
         i20A+8XZT4mgaJFJuwp0ykjYVzcmojLJZcdnuiv8OYCNBQjDFXP4tSawZXzIZONrK9Mm
         uLY7qOdc2ypmGNxvtJE/QmYv1t46PrW96Mv7WZO9FF5xuyzF48XslBVry8rOyJ0/7Wf4
         rIiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751529; x=1798356329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=eSTqkycvMIDmmueXn+OtIaMRz8Lpqp6XcK+uwFLrK0/JDzcniBp8egmLLaVQN9OrBs
         UjQuN5lZPdFEO5/UXaW61vL5DV4zqMXHjYaTTozA+XOBYChBhMb3VpYb6ge+Gk5XGmBO
         XYdpUYo3z8PGWJAXvbx7mWwpHuzHOLvZGRVMCPoyRkN16stpRtfYruYq6wf+RYuh1EBj
         omiJTVqTYoud1udkadfX9GyT+mES0ayy2UKYtZwUjAIM9Rf6K5tjqbX2sU8HrarY+xX4
         muC61RP7PPSuTsCkM7t3ljf001wuSccFqvjAa/qbKO4hliVLq1XuozqoZn+N4k9E5ZME
         gRMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751529; x=1798356329;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bjl7JxsKMumfXTEDrIN86jVP+5LgXe6emqFvyTLr00M=;
        b=GfnCRKHGqqOt/+pICW83jdANVMm30VzNRV7Wjbi0i7TvSe83GeCSEJgRR15Zn4GHhW
         5A0IHo3JQfMKZg59eqoeAWIme7hkt7HPC8H35TT5gkrt34ekwzvyesizKrvLBQvt6B9i
         xdXkrH4I2xukZ9g1ObcZO9Ts/7qLnBzMsNtdkDj7T8ynhv9ZSwFyYd3lQRFLLG3Dbsrw
         lYVfogJl82BIz6Mf7k+C/C/JU/GmtaVWZcP4gGrbx8/RsGstYXFUBhwDRWpBzOxVpPER
         ZUDStRIkkqoEVzmKm7TrrC65esLzQD5E4RejIB6ybsHjLS5TrccFXsGTuq3+3XG3ZHhU
         Tx1Q==
X-Forwarded-Encrypted: i=1; AL+hErHXRzDKyH1YERqe88X1yzZj3OB94eojWuFIk+CLCO7duZM9T0fkEi+fOX23HnNxsQqLWpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXcOXVL7TmaybMQNlLJbZSQoOwcorVnlHNC7YLCzzBX89oaZCz
	RlRLKfVpKWn20zMNAigLauYlo+vltiiyNxt+5+7yJ4lHmg/+wlD4Iki4NDImxyvIb3nbrQWN/dv
	m9AfBh8cKG3GjxVOpRFe6d7R8BkquqtA=
X-Gm-Gg: AZFdTZeFceptAwYdE5icBLzD0LrGGxaoZ/2A6e7rLWXBGcYtUKRx/An0SL2qOJpCrM5
	HjsGfav3vByBL5TVP2o4VD5NuJ/IQ5OWdaS4uVf6dq0xuyHAiQej5T7+3IfAG7VeAJaIIjMQ6Yl
	TJVZ0exGIRpCSCqFsZkxBpVA24TeQaDjkyRZofSNntrig/BaQhABHKaVq5qDqsQ+YO73ha1wuM3
	CU9kyWqsDoBA9OdIQUT4+wDw7J+6fEmsEzncrOttrXxm+35pIrl9EjbgpGtrY988DHEAKcg2Dh9
	GbrcNc3lXdnxkn5hYSMYQRg7pN+dbLwrsDW9UqU9Er6nh94QRuoGFt2RKVU8774vS2Es5soLKTU
	5ZaSrd7q4e1xqsi+tKTkOxroy3yHfA6xcX9LbUQ151y0nOBUtIYOWEYBCSS/X8lsUChQJdbKyyv
	u4F70A
X-Received: by 2002:a05:690c:38a:b0:8b4:f787:a127 with SMTP id
 00721157ae682-8b8e34022b4mr12491477b3.69.1797751529207; Sat, 19 Dec 2026
 23:25:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
 <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
In-Reply-To: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:15 +0800
X-Gm-Features: Aa3M54rOKk-qOQGvzDQiDaQ5KsVxjj-FqkAsufEQzboQooobRfi4R0AqjCJRZR8
Message-ID: <CAAwbnpecFrxY=o_kNURJ-nJnVoRLm8zQqGuOz4cTR7n0KuPcTw@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wro=
te:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> >  - What hardware the change was tested on. For driver fixes please
> >    mention the device (and if relevant firmware version) used for
> >    testing, or say that the change was not tested on real hardware.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
