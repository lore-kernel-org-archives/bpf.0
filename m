Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326454;
	b=TbxflL8mZE3PAq/2MllZU3xVt/iENdQVsHfF0laGAaKC4FKXrNYIuFJDnEf7Qohe0bsr
	 1Wz8V9pY/aWdpXx9BjRwgra+e77PT/3r9vI5xXBg59XCppqAEDRh7Nlf5cYE7PDbUPUYe
	 8vwQ/4fDTQGhdpHbEsZIf7qeeQ+VeXvjiVN6Y1tqv0O0q2T9ldTTTxEp0SZrWu7iUZua6
	 Pr/iy0TkZWWBNpn1iRr6IMPFt76GMR2ykLrLXHR+5u+yirkKJBaXBvmFj3DqR2W+TPMBm
	 FKqeMGh4+Qkv95qAfo32LQKjY35EadaXODA2uiVYUElsmUx4HT4QtYlu6FDLxCsT4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
	b=GK0qu5VUPM4I0MCVZC/qQ6DnpP1A2VN419TjCRXPFW44xKJa6wSuMpZi8Iz9Fqp3lpXx
	 xyBxaPxZ0ZI4UKmJOBPdZEYqHm88zatFdlrrSgdFvfW1mJ23OgElHkGRTkuImlJaUcLyE
	 nDpgVb3cbUz0X1RdEKvRSPWJZjDD11LZdqHBfgBtsIxIaxXaQQnC7fdvQEOo+z0XV81r1
	 xBud2lCfVRN8jVTqzsUIy2tmguulr7QFkpxjovN4xH/cElYFLlDV+E+un84WXSTxNQ4KJ
	 XXMwiaYnayef0eOr0RRKgWbFojVNGIVm3taXFYBHXLu5wjZ2kEOS/mzc+4cQyE7SsVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Nh0UywBp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A9A606A31A
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Nh0UywBp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1392569f8f.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326452; x=1798931252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
        b=Nh0UywBp2eeZXt9eKr/B3WdI6WFzr53ab90cqTBdo/kGjYCn8adMAn6cW3lCE8miD7
         zfpoH8n2N8lAG9UVzEtC20VuVulYq0Z1Ej8DKjSxPUrviN/KuM/hum4hD9B+5hG7hl2O
         t2/fhmOXeNYpHLkyLbqUTJwSKwC7nCxORPCjZ8sCsfHa/mv+EW4Rw13SbXDLw4+ei689
         NFAUlpcPTRqA7g3TUWZSClsGlZ/cdVSagixqM2WNEX/TMwJmWYiSDnU0V6kjEzg01beB
         dxIZJ8yu7Jwl4J580P+tPKfGI8Wws0MhpERRo9h1V8Mdfe665dkmhT+yQVJMu/hs4l63
         F5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326452; x=1798931252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
        b=bt/n8kem5f9fUg590Wv4Qf/JQl+JyZMUxmXVTFMFdJ0OtKPoERjKeUfIHJOFl4R1I2
         jZaVbXU5DqtMqxXGXgF2dfizBXK6SQjhRLOEndG4GrAMX4FCsI+UcfIH8qzkB6tkytUw
         KNJ8CYvXVxtmwmYwpBdE6GqYpw2SQNF+4896JpkLVGW3Rf7D5wwY0Ov7Ckv+e0qsoZUT
         v/v2c1V6AvicDrEMEEG9Hxm1vUVcMLolhcA8Gg1ChALbYiswVDoS6ix4fk32VIxqHeOF
         vUhBi8tyDY8rql3DkBMdMx9Ch5agEwnWiqepciNu+zrRpjfSDGpEIZqYx27jcQzJRvzJ
         tmxQ==
X-Gm-Message-State: AB4q+uGPgNk5TzKmjqts2BBb7vIldkWYGfEzRbTT9KG0Yxs8n4gfgWkO
	UeDk1tA7jA5JEO24HAQnbCtdTpj5f7fY8xj9vpO2qAMvHB/rOHt9oJberXvyR6kOJFpG
X-Gm-Gg: AZFdTZcZ8o1sOcJBj9tPS99mV8wo0Y++db8SdEeuCzt6vDdznZccKupqJuZzlLOc/4h
	IR3s66tI0MmXByKeESUBiK3wjMFTg1tlz+l4E/HPnDT9OGViXxaKTmtSnDDcmCghP4+CR17rZ6k
	12o2lSA2rvW86TfebMMrt6tZtCvE75nzIdwNBCTfh6htpzeq3srFX/9+Bjxjx9HOko5v5C0SUcQ
	gV5qiXixD8Yj5eBowMjejN26+1nfsq5uqbdLGR5HIomJ96WbTBJ/2Tbit+L2Pxr0ENsYIUdxHMn
	E+4LpkUOPL7wNU1joY+TPcFdUm1JH7rKxWhXkNEjCi8Ihy9qlFzy9/oDioCy2GqiLfQ+5xvgUsz
	rOLgUtAIRwuq4fgF0knqB9F9HJ0VAXUEkadg/SvJIDt0lRRkSzLu6upVL8wB7JsuGI7K2TVrNGC
	CFKDZIWU8O3RpMbQ2GuXLHrY4wNrdMj8mt/IAOncxvAvwhwpSg6Tj9OCx4SEuh9UZwN4/vYnZf2
	t0SFXR6gP6GVDmW2c2MKsHxvHaO2EAUJ9hzJH99xTcu5vDJp+RobahGg9nweJQ4EsupJLxdG7oy
	aINJA8uuNMCDoRo/Jcav1/R5hDvoewHnjVEPoTd5s07IpK6FcGnt6YjBW+RWT2L/RLgcEz/ROmP
	FKBrfZhJggyVnUXEMwjOj9O2FneRsMECK5k+oZ0UQTToq8AnalqTpJ6ufTxHmwARMCNS7QQSx3j
	0+rsVfbEAmfyFIPwk/lDByn2fN7vsLcmQUhtgve/1skYzO6j2D0O2TjAV4pb5iK2Hd2Nzbz1TXw
	UWPp/KooeC+EyPpgQpUoz5UxTRfKa7Z20xYSWucjNTmQIZh
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr27441108f8f.21.1798326452169;
        Sat, 26 Dec 2026 15:07:32 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm35564898f8f.54.2026.12.26.15.07.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:31 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:28 +0100
Message-ID: <20261226230728.42052-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0a976276ba7dddc61b5276e1808e76636764fa843ca5fda423cb53432223890f@mail.kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-16-sebastian@sebastiandrazsky.com> <0a976276ba7dddc61b5276e1808e76636764fa843ca5fda423cb53432223890f@mail.kernel.org>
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

On Sat, 26 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Is this limit unconditional?  bpf_pkt_len_is_tracked() only tracks the
> length when one allocation cannot exceed MAX_PKT_LEN:

It is not, and the text should say so. The code is right: if the length is
not tracked, nothing relies on the limit. v3 will add this to the paragraph:

	If ``KMALLOC_MAX_SIZE`` is above 2^29, a packet can be longer, and
	the verifier does not track the length.

The table "Other limits" has the same gap, and v3 will correct it too.
