Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161839;
	b=Z4shNrwlMP/i8aK9jW9MY5Zg/ZlM2Md8przvoPIQoim/TajNt0OaXL/PaG+fuQXJhNr+
	 GXAJY4GYGWQ/2kDBuKY9GCbLaf773Y5Js+duIbqHlCBUBzT2rEgMFplFAvKrLjwKVRZGG
	 GaVV8/zotXo3S3nH7JG89xK27nhp+pDZgC/DD+EScWSgwVMXiY871HY/AkYN/JDp6hAJG
	 3uzit5Del/luXdcWp1FMscOwj8QDDU0ysWQMK/rYmKRBBvo4aGZOhoHWl5w7bP+PQBkXy
	 zQ1BLMF3G3b21CNk3A8MBfLdBm41byh7YN1T4lBS9R8eTdrqjeo8ihXoOpNBeBnjraQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
	b=w3SmWsKsbkF5TGqX8d7JXIMgzpZvXDHkZw0QA0VUClfCbrw4ZjuYF4+jUmE8IRE790WU
	 /qdh4nD6Paorvx0MAc2tDT7kKzRNpQCJWwCp2gkXQqnVaH+sCLEJk6SPrGOOfAtTDgGiw
	 vGpso0Pk7ivxbi3oR6+4puJ2U8D7cGcevXv0o7vmCFR70A5QDiZbIEPOV3HdPX5qMOl0o
	 L0SODpW8D6BsOOz9CYu5YZR1I2lZfweLGimp7t6rHbmIvBNPQm2bql4IzHqvuzhd27WlY
	 Lq0CeaJZGJdgKypEogMVW4Z0qL2euKstQb4q0/n2jWo1zdIyHKCdka29aSvnKdwSoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14526606A32C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 11:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14526606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Htxcbtmo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1888052f8f.2
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 03:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161837; x=1797766637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=Htxcbtmo1FKJXVFEvA/RUyjffSV0WSCAaBdRlTlh2cux8E50bAhK9KDwKCQBhaTotq
         0Hxha51l0JueVemFNVPeYYsD7w+Sb3AUt/Q6n7s83+AUVuV44SriSR4zaiamy90JzUDT
         O5Z2cOqvQNpF4cmL+8h7i3B9AFTAxtlXOw0TKmqdQFglxUzGvi1VXwJyIPv6cX2c3u7T
         EztvSYbj/Vjk2xC1bhdE8J6lEwMztdaZJ2RWT9QWpknotjF1Ap5yCDIMX01ukTKva/o7
         oSIjA+8oQdgMTBLCkskjWt7YRkNIbc1B5t6clpc4ojcm1rQfNlWKYssKJSdOUN4S8IFI
         Uuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161837; x=1797766637;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bi9hsfWswbzqIrf7hvtvqB/rHauDCS6iGhkOLb3JRWQ=;
        b=SVevDwUDL0wBICv14nTX/rbhG3M8GjqkNlTEuNus1+cTAVh2hp7XkLSxpeYURy5H8M
         gKoWqXv8uNNSPpAnJB0HusIXOuJaqWJxApRpUjfzFDk6n4CWsss8aafAvV66bFBWMUzc
         YeNkiZ77dZ9Xd/mV6uXjPduaXz1nYnb5LMcxrK4tDbnf6RWq5T5OAuwdkEjyS0deI0/n
         BP0pGOhtL5ZtlpECaHLyURNT3HNNN6b9qGGiGd2UVC+uU2hg+0uCxCddbE677c8ataEi
         TcBhgjOsSrvGBavGJ/dmd8cBr5knjdDWr5prOdnvqjl5cYGOUhiu4sA6uZhE0WrEuVhZ
         AISQ==
X-Forwarded-Encrypted: i=1; AL+hErFiIyxQkvZHcNZzzElvVfE8V+4qetvLOAWMrOtJy0RLQgy866Cvtiyi4IZOVrrR57+C2Q8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdmT+uMa/e4xrHGYryE5qzLnDZCXXNg6H2Bz0ZI+O0gzWUmphI
	mdOkmEcaDaHPj37DskBKKAqkPRMjfPusdAf6437ZKWF1JQQ5IdWxU3Bq
X-Gm-Gg: AZFdTZfOJGmshHyUiA2MTzukPd4tk1UUOd9dliObt13ZEALyJvCD67AYo1zZU+65idD
	Vq4V5MNwuIsUZq+7FjascHyopfnYiW/KX350gTBDOqM1po6gJynrnNNRrf80+ywGY/fH4wvNFyt
	84aZceWXZhS+OXGzMfg61IeNS/p5QXRKEAnjFAqfbQQEqsJXTna9lMl6SA3nWnvHUCboKxF0pYV
	UpEIqwJ/MWM/W4BruUKUtVQkkVtT1CmYwfgKmBQLoEW7hC5rYjxqPBeZdIIkiYiEhE3YAa8SXjc
	MJzRSA5P68UjscxC5+k9vOPX9mcKlZZDkkpASRbllbr1GFSM7himHABKCzyCnT3R59J3FckQFX0
	GTXFAJXKYwpRL5FpHskTjJAWEKWR+Ho4G5zasPd0zHgHJUylACBcdEpVa46pcxmzSpPhA/sv53V
	OFIfI7We+/8P/j37RNIAv6kiHK0I5ADEMAJKovSRAqwk4WNxZwPHVfzEHt2xIVTTnQu/IQPglsb
	SxH4oPgLNXyUv5G6yQj+5pqa9zWctyLGctsVK4ONfeE27qpFEcSbylKPmP61WwchjjdIQZkDhZz
	ZEbnTASb1DTSC8KzCxj+0WdGP3QcjheG6O4fXNqTMogL+hruZofl4m/pO876UvZAbQ==
X-Received: by 2002:a5d:5886:0:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4e55710067amr5303313f8f.6.1797161837422;
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d6439a1sm3590809f8f.54.2026.12.13.03.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:37:17 -0800 (PST)
Date: Sun, 13 Dec 2026 11:37:16 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261213113716.51f50737@pumpkin>
In-Reply-To: <20261213103051.48342-5-simon.schippers@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 11:30:51 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> +				netdev_tx_completed_queue_batched(peer_txq,
> +								  1, 1);

With the current rules there is no need for that line break.

David
