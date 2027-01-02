Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896872;
	b=aqLmdopVaQn13KBPggz101S7qbvdi129rzhuTLHVX8lSITOSDif/gie1iaMImy9bpAkW
	 AnZEUPu7zbZds8i1rOfFSnjp+p5IR0sRefZIslHVU7l/2e4ntCXuPn8tJwl65mTrzb15t
	 zfc81z7DdcqX6qMJktWxuxz+EVXdukVPnCNGY+MaTLLgIVESrwMyrlW/b/JF/FoGoJ6Os
	 EAnHsjxiySIDEGiON78YjOcCbVoWomXPOEfGZzphnJ8muQjf4xeqjsr0IG+2a92L2QFlC
	 7KNi8tGFWjcf3mFP8vmWJvj6GSOrG4tPaHGPr2YQ7TXUvnyH0AfelHAA+TFTC8FCGaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
	b=EEMqBxWs69KIbn0UP+txCgDiQaPymj4YUvPHf5xVZ8MvfPLaSHESP8J3DL4MGcPNF2+l
	 N02la4fk6Lmu9c7HwS42MrmfMZAmcUoPNa5Hzj7APOxPfEIevpybOGh9VnL2MaLQoo8ut
	 S2tdHhOxJQ64otZgLxg0m7P24jeG1887cmXUgGiO8WEMYhgSB25JbThZnt9fWYIqfBAtg
	 ikZfYXCfCpzwtsfyxGWYnr9YZzQrPQwUbKMybKquMNTTMd/el4WoNit83Hxa9VcFOkWXl
	 6D12Lvk6kkMZyiOzR7jrjfkZHG2l8KkIKQeV0KKyDRxPAQhEKwPaNVm1rLfAyYzhnAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DsA+gj/W";
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1466B606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1466B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsA+gj/W
Received: by mail-oo2-f6.google.com with SMTP id 46e09a7af769-868b03c2394so70758a34.1
        for <bpf@vger.kernel.org>; Sat, 02 Jan 2027 05:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896871; x=1799501671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
        b=DsA+gj/Wb5Ty837aIo4aTB7OehBS2tbSdMrWXjBhVTCSkdYc0iasFqU+FSx4a9JKMR
         tSgJj9jvKc6piCQXPDyZ68M0/soIP5IckPgwazeCmdY6EDTyQz/mprtlsL/VIYe1iJ25
         pPAYlCrJNI+aZdhcRiFtJBOD5Waum/rkM2rrpNXwgJpBgsdk6iqiuwTVHI94ccAZi+Uz
         FdzUrxUOwVC392Zs46oqV05mEtDITxUXBwSNXzBpFqhtdfoCz48a9+tL4/vP3LYquSL5
         x14Xxx4CS7l0yceH+cJstHdYXxhvaaidu8tL3cG/lxmHywGpQ71OVr22HqJkGhhhz8K5
         KHAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896871; x=1799501671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zLkbJAqzMFYW5Mrk1YHSYDMR0r9peMwwViY7uyllU6o=;
        b=LNPdrrfIyDJW4Srvp1+9iR24oq9s9y3iDgMxY+/FIuutHBGwyDMf9ZztFdowq6bb/N
         RaV2P/ToVPfFYhH6DF+TdC8hu2zz495F/4mhLz9N0Z5AkRb/+P/48Tv7m8bc4Au0r3Tb
         YNbDu7yWDGML7tAHoER4rBjisj3nmtgUTgDBlF86wE9PfYo2xdqpYlXuDLIkVtwBmBET
         6Bbhns01oGqd6BEBjT7REbhxRC3nc/lPMvHedf2rsg7eRvbyKt8GKby5fZXkwvtOiCES
         RJKHGZeirLuuDGEoiT0fPwophlDG+SQC1hhxa2ZzT3SKsYe4PLyAacHRC6qsR3YGxRhb
         bHbw==
X-Gm-Message-State: AB4q+uHO7/U3JejvbvQYto0AXrb9TSwq8FE8R0QRIkwfUz16iUMNy7m7
	LnUWKcvuSxxIn9jk8xSsxgVorpyRRdN6KsvCZSBKv7TVzG5lwCFW5lPTGrfZ0K+3ajQ=
X-Gm-Gg: AZFdTZczVera+YK7JjNZ+tjyCRkCbzneh5g+G+cpS19z9YlGID9tGmHdn1GLXZHq/9F
	ACSNMbsEuCPXwmjaE+oLXjl081uWcTt1nklRUIl9xVDgJEAcma/yuVrY4n3fGXjTNLjtKO6KPd9
	S84rmmfCSgVDVf3nlaOkhAFezLdqxmceGGzsRtRkB+spFqlVl3yAh2oVyyYkxW832ihnLoanNIN
	o6zkAw77xwpeVB3fMKP0eTRB6ikf6VJvwdWcdciydDHUnHvw0AFC4FAJXOuZag20YBkLG03L+3z
	2YxRoGjtxX6thKcOnToVQ4SX1AncVMou2HcdovwUhyNhPQ+13G0nrBKD7s6ME3ZgxHfFzb5MLLN
	5UisGZeR6G31xRzJTGrWSWOPoz3yir35zu+mQzRfMuoV9kcxf06k4bDRqhFRfV/y45/Qai04A4T
	n3ddq/HI541WnIhuEVSOWtPOKRHcxHRI+Sn0V40AloqokW+43OoBkZawDVTW0DOihjkwgARyWy7
	psAA9JiRRTnkWpDweN6OpGkMuFKK0f4AHDwDqXcD1ZELZlmfPgrsFzDx1pVmLjd4iJmkjXUjpmg
	2z7IFJ5NIoRFOf8QGjZ0bS6e9kOQJ7kOhvsiioHZY/58jcLLTdNifHS+VzkU9bzpckK9SzpvHpc
	3dBxpW7EzSG3ZgD0KKViAMPEyvanr5xXDoD08D92PTKKO/AA6FrgEwezR
X-Received: by 2002:a05:6830:270b:b0:866:5447:78e5 with SMTP id 46e09a7af769-86683fd9596mr29806003a34.6.1798896871126;
        Sat, 02 Jan 2027 05:34:31 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm40307661a34.5.2027.01.02.05.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:34:30 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v3 07/10] libbpf: Support overwritable ring buffers in the record API
Date: Sat,  2 Jan 2027 14:34:29 +0100
Message-ID: <20270102133429.801732-25-memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <sashiko-outbox-293052@kernel.org>
References: <cover.1798645332.git.memxor@gmail.com> <4e05a3a6cb476401a94f1a06f2d0a61b95ad0c69.1798645332.git.memxor@gmail.com> <sashiko-outbox-293052@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed Dec 30, 2026 at 5:17 PM CET, sashiko-bot wrote:
> [...]
> Can ringbuf_overwrite_next() reuse the cached r->prod_pos instead of
> loading r->producer_pos with smp_load_acquire() on every call?

It could, but the check after the header load has to read producer_pos
anyway, so dropping the first load mostly moves the cache miss to the
second one. Starting each call from a fresh producer position also
means there is no cached value that can go stale after the consumer is
lapped or after ring__rewind(), which keeps this path easier to reason
about.

> [...]
> Separately, ring__invalidated() calls smp_rmb() right before
> ringbuf_pos_valid(), which executes another smp_load_acquire(r->producer_pos)
> and discards prod_pos (and similarly in ring__release() after loading len).
> A plain READ_ONCE(*r->producer_pos) suffices there on weakly-ordered CPUs.

True for ring__invalidated(). ringbuf_overwrite_next() does need the
acquire in the helper, though, because the producer position loaded
there decides whether the next header can be read. I'd rather keep one
helper for the check than have two flavours of it. It costs an acquire
load instead of a plain one on arm64 and nothing on x86.

> [...]
> Can this unbounded retry loop livelock under high-rate producers?

I don't think so. A pass is retried only when a new reservation lands
between a handful of loads, and the loop is done as soon as one pass
gets through, like a seqcount reader. Reading the oldest record of a
full ring is a race with the producers by design in this mode, and the
caller's own loop around ring__invalidated() has the same property
with a much longer window.

If the retries were bounded, ring__next() would return NULL on a ring
that still has records and the caller would have to loop instead, so
the spinning would only move up a level.

> [...]
