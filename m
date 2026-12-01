Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139743;
	b=BrxyANB3ceDGf18HEKjEnDC5v/wGXOBDI9Th1tSdg1fpWihWNxkNyL2iEMl8xiPq4mLB
	 1OrbGkRcS/tuE7vhKmvUqjxhNRf376upGAvMyAJY63jW/rXmUFQyh91njDvtUJQ3Maa5v
	 ZZbRptMoyTHj8cjIfZaqss3hAg5+ZroMDWd8lxw8v+hUZOPwp6jA6pU0K5Lj6h0hJLYxs
	 Voaf/oxeKjyREzh5EGOtPm4von5cZML+GreWuwlyn9q93OlA32rhNYRWhmHo9J7Ly8g4y
	 xr2O8Wwr+Qi2pGeen4JjD71bQIZkP09N8Q9pQmIGFe7zUo7jJi196hQ3wcCxY6tWpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139743;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=JKhqScVZkCyVZLPZNXfA1E6+IYq2GfwmkIl+qDZxNCd7L8YdvNbJZ/t8grJ1S6hWbi5d
	 ifhxaZGiRIAGuuHfygecq5IpL4YLcIiv4l0nnKCHTgXA1qavq5Ou6Ga27sNewnJ6V59/M
	 MDBSzDI+bp5yOP6kLIHRwFqo2uhDl3mM7RvezpTKEzvIhcnFUlbjzWv41FKpLkVs+Zh+g
	 P6jcYOrC85Omv4HYcNLNwoQN7Cfu9r/8n0z3J4fGFgY0T1EKjtRrq40xaJkrhFYJo6cH7
	 JEcj7lz/ite5b/HBZ4r3RpqRLQxB3nCyCQLs0yk1oyft0EV+P0IDYaChpn5NYjHOpsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="F/1/VOFy";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UHHfJie+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6F9606A327
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 15:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6F9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F/1/VOFy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UHHfJie+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796139741;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
	b=F/1/VOFyxbtkjWQLuv4V8CpZXcQ4QzMrvZLhwL00KfxduHa6IQYl7O9mb9DApxvlRYzF1o
	AEoRfLYiH9vkLM9iCO+VA8lCeSwRdw5QnmjmqlqH8nOVBdBepEkDULim6lC/JG+Ue2AA5L
	PNyZek3pT6pvuE3U41I0VUL4+Q9dK/E=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-658-loW5TmNXNiix8VUkX3hx5w-1; Tue, 1 Dec 2026 15:42:19 +0000
X-MC-Unique: loW5TmNXNiix8VUkX3hx5w-1
X-Mimecast-MFC-AGG-ID: loW5TmNXNiix8VUkX3hx5w_1796139739
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48fcb657f32so7120418f8f.2
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 07:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796139738; x=1796744538; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
        b=UHHfJie+oFhaAcoUBj1JFoK8CwZ1H5KBKVTIqKT7jmfldXLII6aeE+wwmqLO3l+hG+
         7NcYkJD510fydzCx0Sqemkz3iRvjbcwztLILINRMQ3Gt6tKhn0bqIemtczrtNuMzKLVX
         QiTaCPxKnYdxpUYb2vtrAsAjCzuRaIAvrWxAr42QYMDSby66+/cTpm+Ejkippne8uB1r
         fFne4vhsVxzmOYd80EzTttwJH0XYNz+/uzoyoa8zyB+74ZDAnR9WkY41LwYRLLgK5xNL
         rZ46xauJ11I3S7xx3tBW8FFRdqwoWrP0uRftu+g2LGAzTPkmRxBWHJdRqkoeAIVayobx
         Nw/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139738; x=1796744538;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SHzXKZT9gFcAVYxFAXbZbfU0BpgwM2tTznTQDpJkWFU=;
        b=cDyHYEoMMu7DkNDRqxZKttTKIdKRzBExY0MJg93yPjmuH7L7UY0sNRVpw0d7yXjsIg
         aFQaZcLFzMYNzMzhGFxo6a1wLetPOxH6AnwsWlqc3p4kZaYBgUUF6JLL++o4aEix8esb
         Pd8TQI2oQn6yYBLNncKZmuVbdkJl4ZmJE2tAElnIz9qnmwCP3rAWZ19IyFx7Hh63G7cf
         MeJ8y3dR3/n/2ugpXzRPftQV/GQCCwlijRvthJgYbQ3moj8+UhzvtZz0AGP3u28HEUXf
         OFRex7pwqJvMzO5FELTL2YtMmVVPiXrFwktMr+a1ClUlpqkFcFf2FzztoeU01r9jqlpB
         1sCw==
X-Forwarded-Encrypted: i=1; AL+hErH0Y7KnS9aN4f87M6dlbFQm3b59yPGdSgIvp94qHcKoX4BcfqfvtSP1yjcU65NT8A1Zezw=@vger.kernel.org
X-Gm-Message-State: APuU4Z85tVumU/WSdvoGEc0XKpmcPYMWZx/KxiRCzWKD3LTJaiysYZuv
	ymWhpDG24USMO0q3C6i2DF2VYXJhV0ALkK9jqh/UsryhDILIAdLcGp8gmpWgEY3akHXA/lLNh7U
	f/zqnEx6lss7NkDVptmm/GwV/7J3EziS2C+5OzYUM530fNLq/4LNHaw==
X-Gm-Gg: AZFdTZcGafQLGtV/VP8+hx+23bU4OnG+UtMQVDg77Qhw6A/4udy/8BJz6B3UTNuryzt
	rEXz1KO96+PgXirNGsg2wxVO1hdAM7z1GcHh4WSCWcYMK47ji2osle2P0/Lr8D0EnEF4990ZCdq
	vahW33K7txdfvydEZDMY00/em+p+EQFkG2BVv2TybRqGzppW0NZ0aOV/0nV04poBYFPMts3qo3A
	M3Ifq6NU5HCAZ3C8Zd1bDIOiAGP8ELk7RtqHFXfJZIPRXvAigrnnoQLAkL7wo27rM/QmBecd6lN
	Lzm0nH8nEieq7Z2HJo9BqmMPvMl8yreOM/kgAStDTtWtth7g9YQQr23SfFuArUJ5jlCgVtDZS+f
	AL/MhURp19xwQrU+IpiWs2FZnZrPo5a8a1xhlkrEeNWXuHyGIg6SHKW4b/YrqLRIbPxbivTvn1B
	p6lA==
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452929f8f.18.1796139738623;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
X-Received: by 2002:a5d:5f91:0:b0:48d:f9dd:e3df with SMTP id ffacd0b85a97d-4abb386134bmr67452889f8f.18.1796139738246;
        Tue, 01 Dec 2026 07:42:18 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm65909889f8f.23.2026.12.01.07.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:42:17 -0800 (PST)
Message-ID: <08aa4bd5bbe71cd546f17fa9240154d7de32966f.camel@redhat.com>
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
Date: Tue, 01 Dec 2026 16:42:15 +0100
In-Reply-To: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
References: <20261126130004.127155-1-gmonaco@redhat.com>
	 <20261126130004.127155-6-gmonaco@redhat.com>
	 <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com>
	 <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
	 <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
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

On Tue, 2026-12-01 at 05:06 +0000, Alexei Starovoitov wrote:
> bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flo=
od-
> proof.
> Last time I checked it worked from NMI and from page fault handlers where
> normal printk isn't an option.

It may not break the kernel, which is good, but if rv floods the ring buffe=
r
(unfiltered), it may as well drop more important events that relied on
bpf_printk.

Another point in favour of separate channels is that it can be interpreted =
as a
somewhat stable API, we can attach handlers to these tracepoints and implem=
ent
some generic reactions.
Having to parse bpf_printk works too but is more brittle.

But I agree, in its current shape, the tracepoint really looks like printk.

What I'd really like to have is a structured version of this, e.g.:

  event_monitor(state, event, next) -> fmt "state x event -> next"

This however needs me to pass a series of strings to the kfunc and the only
meaningful way without exploding in number of arguments is defining a struc=
t
uniquely for this purpose.

There's also the other issue with NULL termination you raised, so in the en=
d I'd
probably need to do something like 2 rounds of memcpy to ensure data writte=
n to
the ring buffer.


If you don't have anything against using kfuncs themselves and passing a bu=
nch
of (structured) strings, I can start drafting that and see how it behaves.

Thanks,
Gabriele
