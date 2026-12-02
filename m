Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229679;
	b=Ekrk4apPCMegxYZoh/AvLL6IWmKo6IPxM4LIrZBBxG6/TMhNNMdUa5+ELnT/bNcWe7XH
	 uFRFMLkkCvABjO3g3XFq8mVE9ByCLTxWa5oX+FvBlKV9fbkE3Uc/4nDVVVH7I2a+l3CQq
	 YyePY/tSBrcXNqECgjvYDggMMxh/p8TRlZ7oEAqMhYkBTFQw4Js9ZMVaUubblDphC7MSd
	 eA94WJ9v2NfgBzOjYOpQDHoWmXfRtktu/0gacaTlQqbLwSQXOGLdqKVrk25qGK5++raBJ
	 BW4Dy0MFoyGDDLWPDhxQXHAAirySZpXxw/UlSoUOnMacz2bvuZLyHEzBcs+sjgOF6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229679;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=s1JFMn4CYDi7VtpbzbHEzdctf+9NZEvzz1qHSE8U3XqBmAEdWOdxkmpXvyVM3A0x/QVd
	 ZJ/a9xwu3zk//KofS5RiTVnYkO9yxLrrYnSwZTS3zv7XOgTnkEod/BVgiqzYUZBLtfX8C
	 sXdXxIUrqI0TZQ3oHXZ+wK5AWxbrGYeVXhdACyXYTQnhu4SobfnDZYErgJFEDAA4wLpem
	 trufKbdHOe62GCof/dZky1ujyQVXKpQ2eng4ZsrsN4Bv+t/aKxAhgVPzgYACw2+TA4OHc
	 UqCOXlV1Hp+eO/SFimXwvDOHb8EoOrzUvGsc0xORnUqjdiavYdXwYGPLd0p2ZqTvg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="f/sKIdV8";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PT8uracX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2678606A327
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 16:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2678606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f/sKIdV8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PT8uracX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796229677;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
	b=f/sKIdV8HvOshmaHbTnbCDrbzRepkam9+YFvwBt4g83fKZ4QDmGvMCGp+WlkXC4rzOmisx
	H0q/ZSRDviH6J8UP+NCzIDUgF71BOzIeHjOECOeAxacSGe55DuyaFVfkZ/BJm17qj67C85
	3aa6U5bAaWq7HEp8G0RGcHNLrOlaON0=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-267-c56gVyxVOCuziHajDzt7VQ-1; Wed, 2 Dec 2026 16:41:16 +0000
X-MC-Unique: c56gVyxVOCuziHajDzt7VQ-1
X-Mimecast-MFC-AGG-ID: c56gVyxVOCuziHajDzt7VQ_1796229675
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-48df02b91f9so1235f8f.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 08:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796229675; x=1796834475; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
        b=PT8uracXCa0AlYq5Mzf3WaUcScHzq4jDzN3g4z1FrsZsPQrTLSoxs538nv9fFLg9Gv
         E1s6GQU1AQ0IqgB5zgACF0+kl+2WyaVe3+fAPRcaWvv88li3WAXLGW6aYelhuYKVoj7Z
         Cw2ntrgQ+yj/HNnRRYvtq3b2TVdzu1a3broq9TINn0XSFEM1N8UDk/q6R6aaCW1QYz6F
         wijTLEgtFnf+OsMC2rkkFWUr5hRYWaRoy9kLx5/lHpSPvlOTixmagqShvaXFXYOnAY4L
         EU3m3uJzaFfGFyVGoTgAJvolNZurK9x7Ww/AVMzm1tHd1sa34GT+WR4zPrfe8svJtfxM
         gh8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229675; x=1796834475;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AqQ0+9aD43BYPzdF7ffUcL3OkihBnl0dC3O9Wg3MbFQ=;
        b=ktSCilhTWj3aGv8oE69uMpd904GsKXW/wSgS4scWRnj1sjEbHQnz1duxGGBiPbVGC7
         +SZa3AjW2kQ8yiKNFvxFkdb0P6VqZqHhLPjKrckgCznyx6p2Y/iFKYxpDWDYtaxEdSUy
         yO/ZLeWU5QSl1KJOzSz9BEOk2URiQe1DQ/GnWXgEXWRrkfOorUbtnUkjx3lVrMrO9vdR
         UZjtQBGUdzwTJAau9KbWpS8LVLj8M4tgOiJ2H1TZoZm5ACTaPB6jFY9lomnqUR8TJ+KD
         YpyfpLXXOoNTzOBijSvRpLpBxL8euQyxSk8HcP70XbjnRp4R+SSkaWwu93BGnbHdyRK0
         hUmg==
X-Forwarded-Encrypted: i=1; AL+hErEpplRyGqxt0Sq27F8SNRXpSTOh6wQ8SNT/Eypyz3x5uIvJBc3/Uo+J1vPLa9HIlGRGlAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q+cejtLXxy4YO9nPPMdlWodb0JbI8m+qeTeL4O8WFyQkh9W39
	GwPgwtIN97YvLYzbaxAqhjSpwuRoN4YOO55t4uLyWwxc/6zQCz+uKvmsKV4YQUzlX++nAEEK2wm
	DdtPIiS13vWyCO6o3g8M0wBJEFFQax01V/Iu7fdi3jNwixb59IOn3qw==
X-Gm-Gg: AZFdTZeLSQW17JNpYuScOhKhRG4eA9wZU9e6781v3GROW24lnFV9b51CAbO8Dfjvedm
	7Vo2qPNbEeQ9Dcivt0rUJV0MS7AmSilPR512rVLBkf/Kfeayq6rwMoFjzRxTNvfWIanaBsd8hC6
	RJlRssG3gxYZ/FeSATTJ4l7qPY8qndO17KwYuXlkqDt3WcuW+0C/N0dNZs+yFyxHI2C36PCkaWh
	5Gb+TmZM+7NaRiyus1SwrUUSwHvEeClZS2ARQUimn5Tn4PdhrPPd37ESA7x42/Awl13PKmlBLFt
	mC5PlY2rqAbo1e0Ey5nmFRT6t2HgrYfHeZvCfwm/TZ2+y8AZ6AFEY3BvwrqW4wxlYu9eh/7jsRD
	4J4c603EOTcy+zccC5VZgfAijgScKGSZEDkhHvmqjEN/bG6FXkuB0Z9ywpRayL5fo12qcRV9/Wb
	2lMQ==
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29617125e9.14.1796229674827;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a59 with SMTP id 5b1f17b1804b1-4bbdb7730a3mr29616565e9.14.1796229674457;
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1747955055e9.14.2026.12.02.08.41.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 08:41:14 -0800 (PST)
Message-ID: <7d3ff99e29991dadc6630acfb2dfef867334c66d.camel@redhat.com>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: Gabriele Monaco <gmonaco@redhat.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
	 <mhiramat@kernel.org>
Cc: Nam Cao <namcao@linutronix.de>, Wen Yang <wen.yang@linux.dev>, Tobias
 Schaffner <tobias.schaffner@siemens.com>, Viktor Malik <vmalik@redhat.com>,
 Peter Zijlstra	 <peterz@infradead.org>, John Ogness
 <john.ogness@linutronix.de>
Date: Wed, 02 Dec 2026 17:41:12 +0100
In-Reply-To: <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
		 <20261126130004.127155-6-gmonaco@redhat.com>
		 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
		 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
		 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
		 <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
		 <DN9PPGBRV63F.21DUTL1IQVKIV@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-01 at 21:25 +0000, Alexei Starovoitov wrote:
> Porbably no need for copies.
> If your names are in rodata than __str suffix on kfunc args will do. Like=
:
>=20
> =C2=A0 void bpf_rv_da_event(const char *mon__str, const int *id__nullable=
,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *st=
ate__str, const char *event__str,
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *ne=
xt_state__str);

I tried that but since the exact rodata string isn't known (I do something =
like
states[id] with variable id) the verifier didn't quite like it.

I'm not too familiar with the verifier so I should play more. Or I can prob=
ably
think of some other alternative. (e.g. let the kernel know about the list o=
f
string in some RO variable/map and pass only the id). Or again, memcpys.

> > If you don't have anything against using kfuncs themselves and passing =
a
> > bunch of (structured) strings, I can start drafting that and see how it
> > behaves.
>=20
> No objections. I still feel you're too attached to printk-like output.
> You could have used existing ringbuf and passed binary data to user daemo=
n.
> With event_monitor(state, event, next) you kinda doing one step in that
> direction.

Alright, fair.
I'm going to try that way.

Thanks,
Gabriele
