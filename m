Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882422;
	b=cEbFyHMoSK0hzntnmu8Cn+x7GubcSJy3QPbKRnCrUd0aj5eYJwGbzBcxIBJlHHHZPuE3
	 I9P+3Pq1zzJcIPGk4Wyj5T21Tiys4HaFWQdWEAeDX686ybnBT9a5X+7frP2ho9otAWSgp
	 M9iRcxFgvUj0mKgmqhjMcOtsVHlWQKbm75uWoS6Qvow8u5wJSxhfGGOaaYc0CCOa3a6Fa
	 xWT+q+r7fNypc4eJnvY0aWw2qg5yGJy+pcRhMrvAJrJNDH2CvvC7MOTEsNOrAMs0qZNST
	 FSaBDNxXiU+5dCq5OSxoZfyot2R8umI4CwZ381gNRSxy+8uXscjvmbkJwAo3gt0pNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=JejJnflP0UIyMd5vbYaM8I+A+rkd3NpoRgQtW8723w0=;
	b=Q2ka498nZuBfnKW8bCaMFKN8w5bTEGrlss2n47yGG+AkjOFyKV3w+BtNT0sVa4hQs+sw
	 ZtW5fJ12xJ1Xq2vG80+9JKKU9UZ7JYi1DaHUFsd36ZMuSGEkpOLZfMnbfRXedecGkjPT4
	 XSS58r8BTYJfQwcjA2/O0oVoLNJeLwy3cccj4v58rYZCem5dTh4ycJhtgvydGCh0v6vSW
	 K29Up++pFAC4XBt0JQYYqmFaIwcUqyvedgLwj5LeyQC/as94pU5xloSEUm7tPTktn8MtC
	 62XyBpiyN3My/+xlbUX0EgaHlctM/UAV9WSrQ7fPvejI9rJvf+LKetrI9Xws1NRHTjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nc6DgC/h";
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9E2606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 06:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B9E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc6DgC/h
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-745497ac8fcso572015137.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 22:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882421; x=1797487221; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JejJnflP0UIyMd5vbYaM8I+A+rkd3NpoRgQtW8723w0=;
        b=Nc6DgC/hTAtkYK3K5FsT1JtQgKAWOX+0XUTZEk0FHxyO/LxBzI+T3U2780PTplism/
         uykvmk+H30A8s41iQcpSSUIHqTJPlEvs6eK2m+7zI8/CnzGaSPvZNFRzu+e0ihwFZxWu
         fzhHpvk/5GQg0Gsx85vDDS+wSyV3vbnlMbezKPYGF+poZ7FwW63U+rWSMpPXLewQfNVz
         2IoOuUNWVLaSHjRjy3IGRIsmyyPITjsXWr+Le4G1fLnmCNMy3Dp1iCtm6gPJST+vjBpn
         glKElZwEEDHnkZkW+TbHdT+19Zm/nl5DrARfbjWTyvgAjqUOh+tYZytax+7ymxuyWHgF
         SMKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882421; x=1797487221;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JejJnflP0UIyMd5vbYaM8I+A+rkd3NpoRgQtW8723w0=;
        b=Ak7/Hgf+f0ihS9FPiV1cFBtfU5Tr22BF5rtuU+Gtteda48q+MyC0LG6F7TDebob0kY
         5QRQZ1eq7wjyalImoQQmstLlj6Ze330Dz3I+Ab24gHRKkX2ZMw9Yer3j8Ii+sCFoe1i0
         kl/fo6O1uE85uraG12AJ609V9FpoGj9v55xu9WwPUE8YlkTwXiTks2DExxUgu6jx3W2a
         ccaeoRk8hUlAQ3cmcoalvF/w3EFqKfLecuaskgsjDZ9R/h+fUNaeuILxSoiBq8OkoXsx
         XwKQQ0yPJehVt3mQDOjS+ZmtrMLgFXGEsXi8opLiJPgsQXze3DSvDvbu4GQGJdEIltFB
         UIvg==
X-Forwarded-Encrypted: i=1; AL+hErFkBNjTBAxmVRYPZklnkXvxKMoCMiJtV+OS6iEQy/nK0eWOfbzOc0IpvlaX8CwlJ8A8eYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKg3yRA5NvPYM/jbx5ooX5fH08NYwl/EphHjH+CDPubeYJAkvo
	bIuxXhpC7OtLNnQVnQ7Mu8KGuHYB3wJ6swXtpRwvCpHssbwVMirxrLDM
X-Gm-Gg: AZFdTZcE/czzK5sSSHdmxYOKVHjP0Z7Kh14hUQ4BKdumLEuVWeF4VPwJ46evwc96vdY
	L6oSJ8YNYzNOrABraG6p0eGiwFPB04qXLm+pvMEEWXIIPkd6OyKEPKQxUM5AHshnf9bGIIHuUSp
	QZ+/5a1Tm93x04Y+QdUGxq0FNe4Zo5BvIZhGMYT/FXQqHZv5YjLxrhMAucLWUYzKciB6Z0ZldP0
	JnKhxVsnbI6mCfnvjlYASLA9TGLI4Ns8g99vwA0oc4MQBaV80TFiFclwu3gXO3eHodEAtVeCJ+l
	dWL33suiOb+bS0Xl9jF6s1H8Tjpd3K3t9cIcWgVapZ4kOV5nkqVNooZfm3HWGikegUvpQd2jDJu
	Ls07WhyHYwPUgVRtR+8ILiBD7ez3fZjPBCFOjX/9s9k1awfQIZ0wVJ4dX/aWW+HTK5P0wRyBJaX
	igIf6qM3tjGDz6ZQxHsfrnEFPmZXI5TB5sNF8Gz5CzSqItae8N96cJzAxUXLUBldqwdhPXnuCTQ
	rftDeL+zsIloYF9q+Usyp1rM3ksmFXvFXO3Tlrow5mscnirWhLQkE5SQUnLRUe+Ro/ZR2cki9L2
	D/HeRSF3BRxJB6H+4QEHGpTPQjkexpV0J4wHDFtHiiMOCbE7CIJP/tLcoQfDePs5O2hWoB6xHqC
	MJi6PLNCAQbzg7H363wiUDjezB9pN5X14M4w=
X-Received: by 2002:a05:6102:1610:b0:7a7:1db6:c769 with SMTP id ada2fe7eead31-7db48f881dcmr2527763137.22.1796882421008;
        Wed, 09 Dec 2026 22:00:21 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db481730a1sm1902635137.2.2026.12.09.22.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:00:20 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 22:00:03 -0800
Message-Id: <DNGTNG63145N.14SYCO0YQDQ5L@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Eishun KONDOH (shun159)" <dreamdiagnosis@gmail.com>,
 <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <paulmck@kernel.org>, <riel@surriel.com>
Subject: Re: [PATCH bpf 0/2] bpf: Report RCU-tasks quiescent states in
 percpu map alloc/free
In-Reply-To: <20261210054909.2538182-1-dreamdiagnosis@gmail.com>
References: <20261210054909.2538182-1-dreamdiagnosis@gmail.com>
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

On Thu, Dec 10, 2026 at 02:49 PM Eishun KONDOH (shun159) <dreamdiagnosis@gmail.com> wrote:
> and hashtab. It does not touch bpf_fd_array_map_clear(), which Rik's
> patch handles.

Rik's patch is not in bpf or bpf-next.

> rcu_task_stall_timeout was 500 ms. 20 s per run:

The default is 10 minutes. A 3 second grace period is not a stall.
It's not a fix. Drop the Fixes tags.

> Not covered: htab_free_prealloced_fields() walks every element of a
> preallocated htab in the same way, but only for maps whose values have
> special fields (timers, kptrs, ...). It was not measured, so it is left
> for a follow-up. Non-percpu hash and LRU hash maps (4M entries created
> in 0.1 s) and the BPF_F_NO_PREALLOC hash path were not changed.

array_map_free() has the same loop. For a percpu map with a kptr
both loops run max_entries * num_possible_cpus() times.
The kworker is still a holdout there.

Pls convert all alloc/free loops in arraymap.c and hashtab.c
in one patch and target bpf-next.

pw-bot: cr
