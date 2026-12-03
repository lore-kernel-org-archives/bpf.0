Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262415;
	b=pRzzFUtPb4qdL5LX3FKfs2hzlyLyWYx36Xy9fhV6m3/49SRo679vnt39FJBpKCP/Lnfl
	 adh6+9dVA72kJW1IT/1F94uT+WDwc3L6+PKGFTD9+h/Ted57IkTK7DEfb+fKsAoYQSuAP
	 kQmX6qqdP2fF1FD1YXNlPopJnEBkEBBCXmPE/8pQAuIzcxCZExT6YyOmplNVfDtk14Z31
	 Z5x0X1lTSqyyQCsdgUzM0Ha4lZ0i1oa1+W08enG/v/HTW8Y/bRpRTwlqmHqC2dNVWTNVd
	 pxOj+ASOXvGBFOkevfoGob7CbVsZEpnsv8EAwPVi5CNgqQy0kxgrwJiV7j5JCVS+Lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
	b=nauyCjd3LtHj+IOs5xL2j8mw3XENIE6J9pz/eAwYEE7duJhOksD0d99YjKIyaxLTqk8u
	 owmkHx+gp+CIC1wOIQTmPOlJTJGpzxguFO9QU3cLSvcxI9nimZ//TTES+IZh4MkdbcLS8
	 tPvuT4VHCgsaXT9/kddKzf0NMyROrrCQX65PfIUXubC0hr+BftLhFnBfnACUjLjnv/HMh
	 70JPkX9NfV4o3HLgbKxsA64IUk4dwzUJ+ZpXXpp6vzcF5oZh2MbeCL48G5l+5Ei0KEz0y
	 J3dRDIJ92I1LleYu2kZOCpb1EPvjS4oJBe3N7qj1z3XfQ4z+XLA8CWqZL+Fq7pEbn0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBBD7606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 01:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBBD7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AoSG93hX
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso9218528a12.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 17:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262414; x=1796867214; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=AoSG93hX2ZRUvpxAfX1rrK6grq497TknJu0nr7VdnS7baWve5mWNk9uvgZI3l6bk1K
         ZDRPvwAX9RDROYUvrZd3B2QthXUB0+vo2FaSw0mPAaj7WKQQ6YjZZIVQsOCQxB6AELlE
         n2/BGdPDRqL/gfzC2k0ae/tUjMcv7la4lG1h7vIhIDglWbCbmCoHTKxuMY6Enwo8WVKc
         e2Ym1lev13qdsxq25FxuxhCz8N95BzjxOwyKD3EgsAmt0g2MOptg7rg8NtUoz850XjG/
         p+OM2iVmp6oix4TD8Qne9UPtpQ6RaRA3+YX6Dtdi/98Byi40x6LthZOawgL+YKqLfT19
         uwtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262414; x=1796867214;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8fEX7JaIdr5HO1MXnPe8y1rk7J88x3+BW19E99bDhg=;
        b=CLvEjE+CiUOTgMxcw9TcGTc+oBbfLDRmJcossuZ3W4EwnRV+hGuD1xSMAfuvPBVwQv
         7NoE32wDvwoKalQrBgLhfrM2cYD2MaLuiAiLB1vtrFfIwOwKJpvGixwKWdMFOA6lXb81
         9IwQURsroTQ3RnKUXTe8vQ+Y1dsS+SBA3PruoFOfv4gu7OG1xyGWZih5WsPwV0EjZx+9
         H2dQCswJzkfhh078keK2PBV8xodMHuWXCkZSXWnxL1N6yBmP2yGsT/TnFTXHnR4OfkwE
         pqdLEUmXWm4a+NKLTpI5Yet55qNjZOPWGNd+5Q7leA6LaAD6mR80GRHBiu67uBtA2tsa
         Q4hQ==
X-Forwarded-Encrypted: i=1; AL+hErGuQE726VZmDxwp4ZecHNn97T0eNShTNPstSrziw7ecAJ9HZs5kTxIdUYLJ6RZ3sBmAY/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Barion71P16Z5KR44zzhl+r+lUD/SMXzS0LBYyU03mQ9mRaFM
	LlCQXZsqqPxHkidyLDTXbKkgmqS0lkl6E9jDLJZeXaz5EEbCtYUtYtig
X-Gm-Gg: AZFdTZeVTw8cGgJLsXv3FgCb6qqtrsQzO9J0q3Iy5KKccjaemcedhukntEfSB3YV92z
	IaXoFnb/jE8V2ZFaEn2BzWqFd2SkeAcKpqkNvzbVmTiLfAjsfOichKVF+IU514SPPE+5wRvRyMW
	K6olYQRgxIBKl7Bg2vs+eLobQzxbpjSfOlZNu8vfYKnlV5Iu5OQo20s2Mu8VuQGgbaVImc2TUNH
	Hw8WBk6BIb5cprlQnR8HZJaoze8OsP1gBQC1TgDtDuXD+m2CYX9KMW8msPM1y8C81IhVb9Rkq85
	3jU2SuRkm/iAq9IyQBvibPYa3xSyV5UBN77+39AaWVpNk4ZV4q5SyZaRZ30jsC6ksrnNTi86LMz
	ADgNXohB/oTrzJa73YraDWGuIQ3qPR5ZNcHJaFroYCkZEo6TvSJP/Y4+apwMRwAq6zZUVQgSCBW
	yBC3IgKJLHmNFaDsoSJFseEcYpSrp5HILKsKSPYXq3pgQmmYYGMGDsF5UsYwLAdBE1biEcC/dS3
	TU6jB1spevAE920eB5zYWUpsgZYVybl0VeiCABSvwb18GYkvJ9ibYaF5epBaSMrvHtIqw8aNuRp
	ToCdXsMwvtMll53zL7R4zMM7WHYvBiIhladLhsqdChCwrNNr7srxFmnuIXDI8hAQ46kvrItIbgY
	4yuoTW9ThNJ9PgDHPv4bXV15X6DbmCoFxlw==
X-Received: by 2002:a17:90b:388c:b0:3b0:a378:1cf with SMTP id 98e67ed59e1d1-3b41c9b2d39mr43220047a91.22.1796262413771;
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d911casm1638772a91.15.2026.12.02.17.46.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:46:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:46:52 +0000
Message-Id: <DNAPVSIKSAP9.3OL5IE9B4V8MO@gmail.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
In-Reply-To: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com> <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com> <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com> <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com> <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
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

On Wed, Dec 02, 2026 at 08:41 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> I tried that but since the exact rodata string isn't known (I do something like
> states[id] with variable id) the verifier didn't quite like it.

Are you on mainline? Then it will say "R3 is not a constant address".
bpf-next accepts states[id] since
commit 5124dee218b2 ("bpf: Allow a range of offsets for a constant string")

Pls try bpf-next and share the verifier log if it still fails.
