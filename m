Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409257;
	b=JX3TvXsFKBZ1ECKj8EvZmND0YwQU8Nlv3ghoeu8+grNU8TocSmGQFhfwAdpaDKFam8BJ
	 T91i0TrtTx3YKlVrcOWW95uFoXs0LtEgSNawGXRzETCPGLFinlO4Wn0OFP6rXQd/LThTp
	 BX56ctgk/9RG47NnDi1ZtHvR0hShw4b53I7wzbGzbJzzjaxogavtPNAOJ8+tPbf+Uzsek
	 KvGbIDTNA9CTrHjVwekqe8TkxOhYJP4DlvYnM4+qn8/2VVrfU/fi48vZ5nqR5vM7LvKeU
	 m/NnQ1pMpim0igt5l/YAj+Gt+nEqqr5NFlr9ElCV5JDcvkIhSgen8B3mzyI2vOYGzog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
	b=GNCMyCSHlAGxJq7gcQW3h5ADDL0YJ3P/+/YlAlouhoxhO/thT+bTbvPrsLF9EaaGAPO/
	 d96JB6z80meI47gsraX7/x/gx+BrqiWOpGPIHM7ME7JFm7Z72s18P6QymuHf5mlPXOvy5
	 wI3iDaLe75cM9KAcSoapuFlLbYF7FH5iA1G+oOzjJzqmd0h/ZQo+5JIbcjVfPR4Sr3krO
	 NlxcQLu6GC9839gyfP0XAR3rYxSTr/pCrRA7igPovfoIjFdlH3Z1aTy2BTPU85IVOOlhJ
	 R7z4ob4PsMaoefyX3iygF8nZ+UwzE5UUKChzveduVuajZGiiyLVQj1MMA4nPQ8EwlPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22574606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22574606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f041f88577so8738405ad.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409256; x=1797014056; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=KteFHUsD92IerfgJlDToFoUTnYqgOrVBjLqO0HiZJhpRFPVLIny8PdAyJB3PV0ZTK+
         lRCqdP0zY2bK+bbuhuTxOHIZDkCDQgEsAv1uamEl+8T2hygbg33F8hEFk90uhGOiILki
         db26vWUlMeXw+sQKOi1lYJNG4mLTztsXvxQUTj0RJfJkaNoNdyme7zhrkIHA9I33+Arr
         caSueVk2MW9ngix06AQWs6lsSFZg3TFkNainQkBavsLcgmbW4hLlXpp5YvwFRd/gbF/y
         qRTbg4KuOhQkgeMG+wcFKnKtxYccT0vAkN96mNx71gv2aWwdA5TLYNtdGXhQ4XCDpAGe
         awCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409256; x=1797014056;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=N6JK/EaDbsGaI6M7Ti5BbTz9SBCcJIT//o3mol1QGcvHNdZONmMF63is7rgg/1pE6k
         tLvAj+E6jddfu9UH5M8RxOOvCyq633ocq8TIkCfwG7zlJKkWq2fxYn/lv4NH4EiVh88U
         1zicrRzLLtMYoix6eiL2kxKGHdWJ2uP4VjLdChfb9vDWpL3lJu0FyyKLmCvaFrMDDCo4
         FJGRtDMOL73I9dutCQhPeKL0YON77wKsPcxwg3WoMhUQ3vpD8XVynp5y31hxdms1EGae
         uiTQfkp6l5aNoJrVK4yJFVG6n21NdkuUMo8vHuO7GRNkzLqM4lOcEaDG0FxrJdkFoKQC
         yCBw==
X-Gm-Message-State: AB4q+uGeDtGVPAXPIZLvdwaJRkKthtdw/O4KwH9S5fqeFJjGFkv3p2R/
	wgnvYlPuZKREVlsIlf6nn34GnhKtvWDQc6K8V72/Jk/MiJXaEO69ybR/
X-Gm-Gg: AZFdTZc5WM5I7UNYcER4ZUOV6wU3C5bOCSIMaKpn8lWVD4Asg8OtDvaULvI3xk7Ebks
	6DBSdRvkts98S97WO7eAmpyZvpFZb8DGGWWkbp/hm9UDMWCe5k82MPSaTT7Xc2imf6uI4td8NSA
	xAxytATskwzqVMfbRE5l2iKuJroE7xOGizxjJucBM88OScjQ7QVysY7WSNMp1nEx+ZMmMdyvqaI
	VYDiBjCY6PVFIoCdWmYjw8GcJfKLwV2JxFRlKX16kLom4M3ZiZeBLbfMmpJGoX+DD9ji1DyCsFt
	yK9jEhlM+Qc/bvd/pQFqIqElp//uuMHGe6ogcLGfvCMoS7N76/1W3GU2MTx5G9qhASKm65Gq+Jz
	tTIicamuw8BZD+0iOB83DJ38ERHuDOMdG9A6iNxXM21y8zmCaJCqmPO+w1ELt7J81HxXhfOw9Vo
	LRR114FbnzI3OCE7NR+m26pQpf8tdGHHk2Ye27a06n9G6IosLAZvO+txiHpkEP1PM4diMpF18tI
	xrNIajlus2u2ILM9QEwNG4Thaehof+9M9Np9B3848kiYbzn6u6GqMl6UWBdFDpA9y/eGCJ5u5A0
	S47JU0jbJbgpGNgRyZdeKVuRRofTym+HKHGbpWvFAMzPJPR/MIW/QHIsduOz3RprGeHqygSr2av
	cEHeJ8TPKBt43yQKpRhAwcGlPAzX4xgtMMFr+Tv8YAsTZ13LcXs8imks=
X-Received: by 2002:a17:902:da91:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f1ba15a35cmr29946085ad.23.1796409255945;
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm17070685ad.3.2026.12.04.10.34.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:34:15 +0000
Message-Id: <DNC5XMYPEPS1.19MK9QZPQWKF5@gmail.com>
Cc: <bpf@vger.kernel.org>, <edumazet@kernel.org>, <ncardwell@google.com>,
 <kuniyu@google.com>, <davem@davemloft.net>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
 <martin.lau@kernel.org>, <kuifeng@meta.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the
 same instance
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
References: <20261204064347.1236840-1-p@1g4.org>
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

On Thu, Dec 03, 2026 at 10:44 PM Paul Moses <p@1g4.org> wrote:
> +	if (ca == old_ca)
> +		return 0;

thanks. lgtm.

Acked-by: Alexei Starovoitov <ast@kernel.org>
