Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892004;
	b=m2X1RaShwXPPhCJmsMQZ6OqDnwEm+Zuiov+6a3UgEyq+kKFXnWi13mm5wMmtWmWirrrM
	 nErQsvVP1TQQjkcFBcjPJ3upv8KvUp+IkrGFw9bfmgSN5Pj9luhf2Gr0VCB6l1jvgP41q
	 jvhnqLzv/CFCngVeeqE3sbjjro4RkDH4aHHv0bvONH4acjZt9Xb5StG0WELMl7/fHcn3C
	 x9ERya5gsUz1RJOoKhWBLH+LfnpmsgiXHfCTuayrEl3iK6+CrImB9lVrwNS3J0yYiuRe5
	 p8pqsvZcSZ9pgQ8qMdwv4GFy0TDY8IDY7+M6+94DArRpPpgjNM6GPLQLSTgnnJ0vZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
	b=tqlC7rEiNHHHQmAjq59WR0ofUqN4K3pUtNSrkOor3HeHUtzSQ/7aUImgStXVn1Q0Emhg
	 cCilMvvhD+r7gWzbITKB72r8ftU4GoYw++C5shO15JwTUcKXqI2TuDxAgQhc0KK25lQo6
	 lrQnwcfo4DNncxNYesJ4lsd6khgK2pDHjPmvmjEoLnoW+UZSpkJceuIEFIJ0Uv2d+3n4F
	 tyBVxSvk5TGI348Dha+/WDJFBE6XSw0q/o8iO7vBE/WKo3bo7/f5prexezK3ZxHXT+pNO
	 p4fhxBowfaPcKZl8ozD1N02v+NngXUVbAf3GFikV8qgP4O1hyimKyHv/nn0baza3Uzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wmR1G/WA";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7602F606A330
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7602F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmR1G/WA
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso62225f8f.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 14:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892002; x=1798496802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
        b=wmR1G/WAB1jRRHDWmJ+3Aga7Ercb99Og3eKOUaMolE/ksZxaNrcRQwTNfFhgl3DIqW
         BLP1qO5M5HqEr+s4zL5PI4g1s0aVgre0VSiQfgHNGqwV9lcAQ5QmvbBzjQ4Vf50dIOEn
         5yUZhbP6o898ydK3Pibx6NS6sl8LoSRndCQa4ReCba7hgEI/PyzIWh7575Lg5b73tLez
         Pe+pbk6feuJab+us661QB1afQxmKMHX8VAIBR1Spes3AXnntCH0C0luKVDERCKjaVTFj
         rRseDTsid8+VFBQ0N05um6FWrIdpNE8WkWBsjS59kMqhCBqkVSzCjQXuFHGZDwqbAZuw
         7qoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892002; x=1798496802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX+17QBpHS4BNoE1KjX5WEmptXW7d4v6B4l0cnPQbsc=;
        b=m22IGBWJ2RN68V6OFGCkg2x6xs5n65VRIYbDPiL7kd+dPrCL37l37mjO3K2jaNaxvR
         XFEC2Jd6T3+BLT2dExrHdGORVsAS3kdxWka2WSTVsbk7CNsJuD5kiVqk2n5LxRI3Vou/
         e4YRh/t3My0v9T4Xh8N2TRh5PSxir/h9V/m2nRGQsHl2WYmOmdxOQvIvxIGEBRXxaXx2
         0Ao4j/AfhJIt7kSQrRJ/gZSOW0HiN8A9CbdIeuJ/O1Xmqm76/iqShgmVb7kZf93NcUc8
         hxHRTbqXXl0VlQBb3NqqAFfI1fX55+EH7n1Yeud6Vcd43gXDkx+TxYn+G88/5b8pv8t0
         7vFw==
X-Forwarded-Encrypted: i=1; AL+hErHEy3YMLHgPsSWlWmy0JRL9EYs0QmELJcQY5vxaFYfzkP7Qba82bYNIZe7ZLutngNMS79c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUe31vLAHHhAw8aT47qHtkWX5R6cEa+cvyG+bqz00dJAxbADQE
	usvqM0nr3DaOYjPTgMZMbVIRMGr1Rf9zywoJ99905HzVWC0LVGABEFKq
X-Gm-Gg: AZFdTZdC3hpFUR4//RN7xNIcyhe3vhTQVNLfihbPpW3Q5M+5TaOT6aE/Ovf1zvKKI9V
	NouSxJzLldt2PKP9VWmrNkXuFhCRAquRMuJ3V2cRCoBn3/oPeM20qhBMcXovJYsvny74MleqRal
	ZhdVaXsKSnpp+d2YntP8BpNruBJNsFo64ECmboo86C5KqKDAl8ldYgfvK8ancn8XDkHQKexO9xp
	waqV0dUvUVL6yW5Nxsx4/D8hDJXb5FZdgu1HQYL2HJ792iCYbeBVYnc63dRD38zw7LeS1agohic
	dfT6vPIp7Q0nXPFxIs4byR5kkuOZ9Zg/iyaKYm+Y1UrG/fbIUftA+HmXEj0NorweWS66YfVqDpS
	UjyHLFB/NH9J1+MYze8T2KMla+FjHyrm4pnPRhxHSeb61Wj2GO3DCVsLWEp6FCBRiBnpZhzzakE
	Lkf6CNtPjUWvKm1NMhBKQyM0NQplaFgl1ooSsZxcWs2jux6dpOQIhS3h7Y5YUHZJizksT+Lic3y
	C3wOjYJ/E/GMsreSm0AEuqycFXtc203YXMXt0VIfaQlb+1Waiu7cWaWdB41V0sIvNCbcWXmiUZH
	78L+qG58QXsAlZVcCKTUyBdK6+CNxOW1drLrY4ijgOiHzKRxKepFWSYp0+ierBkMw/L4KBT0UWg
	FUkS13vXEYI9hth1nXesv9v0FtgNYAg+6bcI28lMHUp6PyW1eQZzPnq/UzX1lxlOFcmWeCqPPa6
	fXbPrlVxZVCbk4pEHh4Vyop0z7
X-Received: by 2002:a05:600c:6207:b0:4bc:23ab:9b84 with SMTP id 5b1f17b1804b1-4bdcf8c1d01mr3213115e9.16.1797892002617;
        Mon, 21 Dec 2026 14:26:42 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm245547455e9.6.2026.12.21.14.26.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:26:42 -0800 (PST)
Message-ID: <f55a4996-c476-4051-85c6-a0221c57b94b@gmail.com>
Date: Mon, 21 Dec 2026 22:26:39 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] io_uring/loop: check task_work_pending() before
 sleeping in io_loop_wait()
To: Yun Wang <arsenova@a7snv.com>, Jens Axboe <axboe@kernel.dk>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219034738.2729132-1-arsenova@a7snv.com>
 <20261219034738.2729132-2-arsenova@a7snv.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261219034738.2729132-2-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:48, Yun Wang wrote:
> Unlike io_cqring_wait_schedule(), io_loop_wait() does not check
> task_work_pending(current) before entering TASK_INTERRUPTIBLE sleep,
> even though __io_run_loop() only runs pending task_work after
> io_loop_wait() returns.
> 
> Requests submitted by loop_step() can queue TWA_RESUME task_work on
> current (for example, ____fput from IORING_OP_CLOSE, fixed-file
> teardown, or deferred fput() on io_uring files). Because TWA_RESUME
> only sets TIF_NOTIFY_RESUME, which doesn't interrupt a
> TASK_INTERRUPTIBLE sleep, schedule() blocks with the work still
> pending. If the awaited completion depends on that deferred work (such
> as a pipe write-end close delivering EOF to a reader), io_loop_wait()
> sleeps until a signal or an unrelated wakeup arrives.
> 
> This was pointed out by an LLM while testing a change that defers the
> release of bpf_link files to task_work.
> 
> Return early from io_loop_wait() when task_work_pending(current) is set
> so __io_run_loop() runs the pending task_work before sleeping. While at
> it, move the misplaced closing parenthesis of unlikely() to cover the
> full condition (non-functional branch-hint cleanup).

Looks good, thanks

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>


-- 
Pavel Begunkov

