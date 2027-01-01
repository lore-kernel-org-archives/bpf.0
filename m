Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810257;
	b=yd13TrvWWWIxX4KU8Qy03YA0WvxfqYNjFpYk9Zrsw3T+w9xy728v/orR+neKZCtwb1J9
	 RJSmxL/t6IMcVBcJEcBfutN+99CXBKmf270AHxbQBE0V3mTdUtbLx2yoICbXrZ/CNFw74
	 f3Sz8RPEsvnfGndunmVV8cYsWq361iHFnKakiSxSkkKUACGu7YwNn2ft3309rYaCcvLe9
	 2h5zmjlqA6Auj3lIzg89lASzA5NHWPMnrGXYCyoW7mYp2Cb2beZUz0e6mI+2qY38i0N0I
	 EfezOOigh+XCQ0PdoLOiAk5ySJTAvoxW1I8AcaVZWKS8SUwxFVxCoujJBSV0kjcph6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kgmJ+KKPO0PKdh9Wefv1UDahQpnao+B1LduaygB8NWM=;
	b=H8tPuYnfsYcCZYriCgxjAlKUWdNGanyxGYTGnPgc2omYVmzBFaGQ4kJ7nXUKrAf0Dffq
	 FuLhgN7phQht4VwApY+qazy1GcdcykxBfZuBv+4+U6LgY9yzvYdGEhKrKAjo8yMHuTMGj
	 aeuoH+tz52RxuQ/iHyNLwTNZyMGfHBvcR13OmAWECP+qTURnMubEQVpsgrzRyA9+Q9E2n
	 5wWAIozhoSwz5rS/MZpAsyAt+I5AnEY9wO2QkjV1JN842NjQm3LoGD4//tn2+e+Hj3P63
	 go2FELP30c1dAVzbXnwL0U8N7yz4ZInUniDjCVYiEoNQvFZJLvvKZTTWcTR2z8ePy2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wc4RArgG;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E89F606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 13:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E89F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wc4RArgG
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso6107950a12.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 05:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810257; x=1799415057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgmJ+KKPO0PKdh9Wefv1UDahQpnao+B1LduaygB8NWM=;
        b=Wc4RArgGh77PAb6dDZWfNKZLwz9MFBH5tDfkOYZkJqVWOhUEcy1rBg4ExCgGmWjo3r
         h4+BMtS3qiZehLcoazOoH1PyDCTwx78ouAQu6MYkfUee3okDsbSJVUZ6uCLPxxIg02Yy
         fIBRcbq7R8LnRQByjsJEyoTqxUtZF/ERLIMUq6Uw7UyfyXOVjDjat+jak/ZMDDVkCKgI
         o8O/VCD2EL58gBTZo5HP6Hnb0FH30xhsakDsTgnwNWhbxGdtKmH6q2WtU6+uQL5/4H8e
         9mIkFo5cQmZiFhcNKNOqj1e6CGfhrBfDaJrf4aSbLcpCNm81EfKH42wgY0HlQ6HTzJzI
         o2JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810257; x=1799415057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgmJ+KKPO0PKdh9Wefv1UDahQpnao+B1LduaygB8NWM=;
        b=iTLRTQr1k6iuqLok+HtiRzgtjtG+3dQmBaSF2DTxiblXl2anT0/MoP6DSRjpwREghf
         w8XlmfU1qMEmk/qoWdpMMi1f+LU9bG/xesFNDKzuxdG/uMesrxsynncFuZnqQ8g10CVv
         lyNo9tHVM3ppslmpLNZJtqZVeL5pYzIZ6rwcxaIzLjHDOMYkXDMeFDiJjf39jWtc5Jke
         heZfFl8HmhU7Rz3jw4AEX5T05uWRB6nUTyXLoQDE6dYA9+CazRQAxXKP7vMda1sbMx+S
         UjSGZTVEpLhnRXtp/T5cbsHxQSqO7aCsmWDaG7GTvC3dXxtA1SoSJSjbyb4oElJ/scbJ
         ZEsg==
X-Gm-Message-State: AB4q+uEDfCs2bNSeypmmDBY97qTbEec19qfZAlf9g5otPZdhPFVACQKg
	JNGn0QwWr7aIAGd1Evt/UWb9wT/v2QOht/wyVwtwEpGHXkDP8FT2OyBj
X-Gm-Gg: AZFdTZePiUOJqCJduSiIk6zSJumb2V7ZhsvQGYAcn72l1NVVX1WuRXn2ICupPGeLwwF
	q2+gajjbvO0JZMDSkNNhPYr2S94z5F8//mn3NzvfIWzuqN9QtG3x0EUMRSsbmQzZ2rL/dJkbMqc
	bYwpLNO/X9MTfSm46s90fwrv46Ym3uOsY6obJXGYC/vjtsHRmLI78yy4yagDxojOHYEDy2+okoQ
	BhKtMz7GBoIObynAcqqIb6SnLhH/Ntlw+OmGF6OQeEQw4OepGGet7B7Ae2UuaYPRRYjZ5x6HDkG
	gfn+/tGT7KXSOc6TYatXLF5HnbJ0WvveyzXu9tD2mj31dvG0Wv809mexy2EM6Il+TMaO8m5Dt8p
	glzm10iuwZcOtOP5ibIZCD3VaSJMqaV91V76x0WJjBkVwWj0dRJbrWKtTSzM5dy27AtLs2oQClt
	dnyBZAXtiNrfLCW65j3qLrxAcKueM/TSfcdNv5NZRZc3xJ47+2/+c9Jz9s3/0j9vT2oz44EYh1I
	FhxbT3mvNOvCoSJjrkTFF2Kl3Jya7dhn9FxFU+Mo5UFQ+MFBUULrpzLsc6BUmJVBXtmzMU09THJ
	w/9my3pFQnJf6AuBdN0rRVK5k1KfnBkIUqjD8uC7GpsIFhbpQaIuqxkwiMyg
X-Received: by 2002:a17:90a:d60e:b0:3bc:be52:4256 with SMTP id 98e67ed59e1d1-3bcbe524427mr7100204a91.23.1798810256608;
        Fri, 01 Jan 2027 05:30:56 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm53396951a91.13.2027.01.01.05.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:30:56 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: panweiping <panweiping@bytedance.com>
Cc: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH bpf] bpf: Fix refcnt leak in prog_array_map_clear()
Date: Fri,  1 Jan 2027 13:30:48 +0000
Message-ID: <20270101133048.748223-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227021412.379994-1-panweiping@bytedance.com>
References: <20261227021412.379994-1-panweiping@bytedance.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 10:14:12AM +0800, panweiping wrote:
> Two increments, one deferred put => one reference is leaked per
> coalesced clear.

Reproduced and fixed. Tested on arm64 QEMU with KASAN and lockdep, on
a79543c10b20.

To keep the work pending, the test runs as SCHED_FIFO on one CPU while
it opens the map by ID and closes it N times. It then drops RT, closes
the program fd and polls BPF_MAP_GET_FD_BY_ID for 5 s.

  N        before     after
  0        freed      freed
  1        leaked     freed
  2        leaked     freed
  100      leaked     freed
  10000    leaked     freed

The fix looks right to me. A false return means an execution is queued
but has not started, and it will drop the reference taken by the first
clear. The extra bpf_map_put() cannot be the last one, as
bpf_map_put_with_uref() still holds its own reference at that point.

Two nits, neither blocking:
- checkpatch reports "Invalid commit separator" for the dashed line in
  the diagram. git am keeps the message intact here.
- Reported-by names the author and has no Closes: link, so it could be
  dropped.

Not covered: tail calls through the map while it is being cleared, and
other architectures.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
