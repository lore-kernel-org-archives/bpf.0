Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433710;
	b=12oJZvBObPjKfy4tkzodMaU5FKc9Q5ptAxSf3+hom0yC21kDxuIl5rpm8bqG0lLLRbqx
	 LHXR6B/TfOPRim8LYjIePgEV/otL5zXWfPR3sNoC5b/WGTl7s6n6HGiGPKT7IGt7UNXog
	 HUnoG0fR8eFvhCNCLg1lsYvz/ZmvcrEitQncxzFLWsFUklzT+x7TepzK2AnJtFItuNRdX
	 FgcadNnZ134RhTJFBXP0jI588EXzkjaYFlwkJk1ESx86qtH0pQR7XxNZwmQ2teGvQVxeg
	 sDnbNeydLnHIiwhfk7VbbSANYuBBM4zC4MT86vFp6kOFW3ibMMJZjUx+f2gsZjgBXbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
	b=aH+vBsnewtgNDo63g5eO7oaPfFLYG9UiKJ+cGIZkmubc7kRJn/XABEyGG1FIeyNyv4gl
	 ft6yZo/KPYhKHyF5HsE93MY4qlymnAZbS78+W4wL7nDFv5Few5ZbFgOxfii2Hbm9yOnIk
	 c/OjPZwboC4YxOUfjnIM7+YqTWmnKB6FnvPA1cQjmo8nwu+xSkMemHiuI9XSJlNKotKAu
	 uVD+u0aiNYUL/1mppszTCj7ENk2WCyzMqDxK/tLXIraM615u/SpPHVdcL6755Gxd2tXrv
	 5JCOdIyfC2VUmFxFGP8csZHbB4ZwryCwINGFVAFtggBnE/KnWCEKzkAfHYjiEUdIPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB0F606A32C
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB0F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1064061b3a.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433709; x=1797038509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=CLdbrdhbnKBRsAyP1OuNQqmisYuG83Z+WDT/tRErAVG8d2Mm/phC22OUyToXqb9dk1
         QYMIFIhHIBQUZSZFS1gANrCFGjBeJdxeNCuQGsPRhV/0f+rhOHnNYtkRwMxpnUEq56bv
         sfL0hWRnCYrRPOeWIb+JjPuFSHZhLUFiBq4BpkFd+XfnEaRjE+/XL5oVtlpUwgAa97kl
         YleE0+TQrp8yiW0ewGwLqllrjnHfOfoo5sE/eLA3ezdPtPOWucyAoLm+XYgNrh3NA4Js
         IVV7RoPZYQwI7LFAc4jST2WPPNAz6K8w5e4T8/UpIevg5GT6+5FdCIjWz7aHV/U/N7Dt
         kblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433709; x=1797038509;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=TXj6SuSD8gaxfSXf2x0XyC18Rg59eqFTafcDQC0HKLE2mRhOPiAf8Y6/RTE+rUosuo
         fr2f7qobgA231LhwmadOxFTiRrI7IbKvT2nTGwhpAKljyDt6XZiZoTyvGZrjzWuGHNcL
         G7UaOotN3iHpipTV40OzJOAboGX61KXUv5Dg1hGXt8rRtOYASzoemR2DlAvq6fu/KjMS
         tneoZsS6bYlKv0ICBpYfpHU2pPkQQh/6Wel5tsRBN/EMwkT65r9cUnOmZh/vy7PST4FA
         lX6gw2c3HsemHcEoq6BRDKfcnr6pzhIEC6aUTPTLtNTqEXFKj0YIR837q4TFVemJcMAA
         MozA==
X-Forwarded-Encrypted: i=1; AL+hErHfi6KDvl/ZkasjWLkzrHxHpCOyF/j4EG3+HlsiEqMX3V1D/YN/nGjCk8ixec4cjGwdPus=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5kpRfy1frRalVbDNmmprYPk8D98P3OVXNdRIrk7MPlODCyJXK
	RezOK6Biix1IQYN8/IN7M9UIh2oPTN9xPiaRnxj5hvXvaWoAx0gpRc8F
X-Gm-Gg: AZFdTZfVsEaZrhYP8M08VGha5wgiSPmyUsFgqRCc0tKJV6higyJmZxtNrGjdugS5o3t
	tJe9AnvSaRZ0ESEIoHrrBEWKky7mnsdKxUcQgURzoi8hxz33kDxmtYP4O9hkLK1ig61z+ZL0uk+
	+y9DFce4gqx21HcPkZDropwtsF6z8Gf/VNva9NIpeg0M/KQd6KwV8+cTAUYsEkqTW9dW0CmOxfh
	ozBheXkP//8dEXPMjx+oRhW9wpGmBlrGW422V/oMnLyHAAglejFUDebwTToiJH1rzkaBh6KH1h+
	itoSTROQEZx7P0ziTAUfBPOjI81/PiD9CawX3yl1yBPOL1/bUM2ui6x0bn+IOenMjsgzd8l/0uk
	Rhiy652ZW66MJ29phncTpP+eGJAx1KiDIiTuxmDlEtm0/q0IccTjyKAsPmgvHeSn8INkpV6iH3r
	JzM7zN3tFimSV/mPruxRTinUwCcHhw5K85nbBzHSLEBhoVONSqdobxTFC4h2I5BqOYTmgkxsrF9
	cswtwBaMdVx5vRAp0TX7xCeJGhtMeaaUjPum0hoGPoGUTIChy6TZhYu2wIYLoNUr9ilv51TogNG
	qZdDxYhA9xY6dG06BnLpCzpkFRijRfZarBwigfiznwQGLe5tbXHDuVEXMm7LwirISaKW3w0yMMA
	18tprk67reWnUwPW4TN8gfEN01PdlDXP7qSEZ
X-Received: by 2002:a05:6a00:178d:b0:89b:6041:2348 with SMTP id d2e1a72fcca58-8de2c66ce18mr2483103b3a.7.1796433708943;
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm2514762b3a.16.2026.12.04.17.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:21:47 +0000
Message-Id: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
To: "Kuniyuki Iwashima" <kuniyu@google.com>, <luca.boccassi@gmail.com>
Cc: <paul@paul-moore.com>, <andrii@kernel.org>, <bpf@vger.kernel.org>,
 <casey@schaufler-ca.com>, <daniel@iogearbox.net>, <eddyz87@gmail.com>,
 <gnoack@google.com>, <haoluo@google.com>, <jmorris@namei.org>,
 <john.fastabend@gmail.com>, <jolsa@kernel.org>, <kpsingh@kernel.org>,
 <kuni1840@gmail.com>, <linux-security-module@vger.kernel.org>,
 <martin.lau@linux.dev>, <memxor@gmail.com>, <mic@digikod.net>,
 <netdev@vger.kernel.org>, <omosnace@redhat.com>, <sdf@fomichev.me>,
 <selinux@vger.kernel.org>, <serge@hallyn.com>, <song@kernel.org>,
 <stephen.smalley.work@gmail.com>, <yonghong.song@linux.dev>,
 <brauner@kernel.org>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com> <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> What has been changed then ?  Any context ?

bpf lsm can do a part of this filtering already:

  hook                 runs in  socket types      limit
  -------------------  -------  ----------------  ------------------------
  socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
  file_receive         recvmsg  all               final fput() in receiver

unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
unix_stream_sendmsg() has no such hook.

