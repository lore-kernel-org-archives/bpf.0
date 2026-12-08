Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747900;
	b=whYI9SFWVnhchTIwkBpCS9ApyxicTa6oztjaWXThNKmLqWaS63nCHzjKiUWi4Na5/G7U
	 c0Ui5br8b0nXrGOP4+6c/qTsUDbbVCgyJoH+1KKi8pBPn89SSxmmPrQxviweip5lMqfcl
	 dSNAQvu8ymjDjKVCc8fVGN3yTU4UwmuwVS/V0TK57c7TdO7NE4NdmgAJ3zif6kkCBjcH9
	 /6T23c9GB4StRDlT/cUJGmLkEGCOwWE3ov+4obnt3NscX9NXE2KpoUr90Qh8LbzEaDNQ8
	 eRyopyE9J4scEFWOzTkddVEBCayriQIObzKbYlV+byvh80OholB3IQH6lmn7UUatwRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
	b=UfCHFFc//B5ipwsF9L3xfk3zlL1HgGK3GKiSZyr2hzcTyBTjevQdbYZq9dIt5XmwA5ua
	 ZcyA1ACAYjqxdRYo1EQud9L1KR0iXv1LRli6rdNFN3166/kY8Vpdr/4iUImcIIw0Mtpc3
	 bSLNc2vL7goeQ5DX2Nt/s2t5OFpGvXNzPMZqVxTDOU643R8tzcBBh8mbBBhHUI1wb0jfp
	 FfPQ9ZV3dDI45FOcuHmYNpk0dN3HEw157y01S5KrTW4zRVtsncGEzWMTwGzvgigIAVfdQ
	 tHkEGpFC+XvYBdcMSi8W4rFpO32T0pqRkBjZIkaWB/QxOcmE8q8YLi6FPXr4qZ4pdgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm5a1Tlw;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB665606A335
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 16:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB665606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fm5a1Tlw
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f01145a64bso11862e0c.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 08:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747898; x=1797352698; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
        b=fm5a1TlwJ6uGR2riPRZskEQ9fE2RoDHU2IKZd2f9SnrAXrFsEValU8EL6YtzJ7KoQb
         jt1t2uZ5WPNvV43O5KFMZzHvwiR2kDIF5BSSC2oa+mAtoq8GDEuEOuFs8SmVdLmlWf/B
         HcmuoTPr9uE5b+ooKbMpyqBToPkcu1BOT5PgRIOQO4E5sraPe5JiZ0ZnKQ9XxZRHntYl
         ktkEVj4IpJkUHVtMcrPLHy+3u5e72u7aDuV6HEVu4xM0f5qUJdCsmjquyEkLYqUWA7jE
         y7QSA7tLUVz35IzDGjTMd1BYmVUKUnCZkPcD5qAKVBaB/lmEUvenWrFAVMBuQf1THHo8
         almg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747898; x=1797352698;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fpws74PHR435e4OopZWZaXe9KRuZW86EtFBWI/4K4mQ=;
        b=OjCyNsWSMyrLFGApz/QxUD4BLCJIuIKI6MC6m2ta3kaq11jGV90dEeT6+XVUu7Sn43
         3rsjWkSlhXPzSZIAe4fvC0lsv9SQI0AVDsE7rjmAlLoFrYuvn7okQ10b7SG1pR9ZWXGm
         c5W2Lueqe0gD5hAxi2e2ns/onfWNsa67lL4WTuTWqptIC2N1yvW2ASWr3swqGGpIsmSA
         eNtUIQIfZYrExx8viNY7DLr0ohL7Tn0QvVbMf4fzjN8kD7OKSDXeHSaxXeA0e3xcdl/M
         zw/hjXiffwhoxq40lhE3FgoB4hingURpELFUszjvmA1nGhGrGlIt/L4+6CeAU+stEm3D
         +9IA==
X-Forwarded-Encrypted: i=1; AL+hErHzY7ACgUpj/jxPA2li1dAcL4dHHyUT/0KdQMETcyV07cGYOFn4BPoi2K0tIvoUM4Np1tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKrLq7rEudcpLt5MnnqtRHQA43axXhvcLSHzrz7tkunjtxaJDC
	wVy+anZ4J3JV9oqbkWRjWuaMUPU5oMOBxEvUri3RrkNeDmP27IvDZDuiq+yExzeP
X-Gm-Gg: AZFdTZclMXaiP4wq1gmxYOvaMP7Vs1DcrQqOV8X2FgoBZAB92VM/f6I0l3k8buylgVk
	5lvlAui0ymEzRM2owYc5LPP0cPDMFmqQWB42DYdofT3zlxAzDIslGaubrMTh8LP+E3eSG5hDwSR
	8BNGgK5gtPPEEVlnoU5tQlImx422yPGB8rRzh/lLPlMRr6pJ9V6LyCMknghGNsneQwR+8w0khVI
	/3ld3V16/nSOqlE2vxrpOUD8alwVNitRcYakNMSGxEhg0XtmZXF6kxCXSno1+gr1Wu4GH1wOWJt
	oV6wLRVG6di/zfbE2pHyMngnXVtCQlIoBsCSW3A7YYq2CRlrwCqPS4S7hSFyd73RZG9oSX/z7ok
	37qHlfoY4FHCMxNpzWYIgGTy4z/YIxx60bE1Bb9q9RwH393mXzzVc9QXPb7RqckUKZkUM6i9Ha3
	KvdApGhun5u+SJus4Q0HwSVL1LzDMzsEIh9I5h4hF81s9W47BetHDuU7QqgaKlRg2suHWjCBd5G
	/aaXtK1/FmwesE75HsmIrE/S2pI55M3Wj8oQeU4KXajXH3DCeYV81w/lS2JeM01kFg6UDXtCVwT
	UiV4wsWz3ZMNS5viN/wZ0c62sey0q9JePMtFQYwPjq88lCwCkiVsuyE+r3/3sZtzpS9IuVEPHPY
	/wHbLQ16BG+iSm0pWPoeJ4BZjPrKuwQAFqb5BMJg6fT3ZuiZLxXiFJgzcWw==
X-Received: by 2002:a05:6122:3a0b:b0:5ea:d32a:16de with SMTP id 71dfb90a1353d-5f01d0d6d8fmr12940083e0c.15.1796747898457;
        Tue, 08 Dec 2026 08:38:18 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4506607e0c.16.2026.12.08.08.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:38:17 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:38:15 -0800
Message-Id: <DNFHZ07KIHUB.EU9SJX4IRSDG@gmail.com>
Cc: "Andrew Lunn" <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, "Eric Dumazet" <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, "Paolo Abeni" <pabeni@redhat.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <netdev@vger.kernel.org>,
 <bpf@vger.kernel.org>, "Xuanzhe Yu" <xuanzheyu6@gmail.com>
Subject: Re: [PATCH net] tun: release BPF program reference when attaching
 it fails
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Yige Jiang" <yigejiang86@gmail.com>, "Willem de Bruijn"
 <willemdebruijn.kernel@gmail.com>, "Jason Wang" <jasowangio@gmail.com>
In-Reply-To: <20261208051013.17645-1-yigejiang86@gmail.com>
References: <20261208051013.17645-1-yigejiang86@gmail.com>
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

On Mon, Dec 07, 2026 at 09:10 PM Yige Jiang <yigejiang86@gmail.com> wrote:
> -	return __tun_set_ebpf(tun, prog_p, prog);
> +	ret = __tun_set_ebpf(tun, prog_p, prog);
> +	if (ret && prog)
> +		bpf_prog_put(prog);
> +
> +	return ret;

Acked-by: Alexei Starovoitov <ast@kernel.org>
