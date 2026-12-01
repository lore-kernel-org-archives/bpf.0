Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109291;
	b=d71GXwOnTyOJTKhgNap7mKPW9aC/7z3Wfan8FUAaMt2/JJCQ0ONADISDJoX+6BeiRQdy
	 Y5PwXn4bhSnhBaF7+FHWvIThYPH347C9zOyCvTV6mhXqghSdV9VEhV8lsZMj3xXoUvro+
	 QrIGFjiB5Q+QbFCDwvPDuOsv6d/CLnUDwKZzht8INP7aI4TIEv+9Mb9shzMoXEnsDz1yD
	 0bylwSSNvxAgao0BW58VyBY2vKNSgOmb0Wh4Wm7Jyzkye+yMFa+fbkV7cWlpMas9jbTeO
	 DyCBEsa0sJLR+h4p2iSYKI2VBYmHmst6yIZWAZmkwdyoi5Re3fwWoLddFWSsLmadbWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
	b=GZDfqiOHG8NLkUYYYGpWiNfSeUIufAb+qyLjJKQszudABybZE3UfROYRk4dmI3VKbxFz
	 voTHgchFCzjNQsHiXM+Dhgotr3wc2M4VvL82VaDmot07bTLmQcvLaWz8aAn4KjRQuRlHY
	 3iSxyd0uB3SNB/7RqSTp5/Bx6k+izp086R0laqoIGMOnq+wOTkIEX18RvJwcdZe8iepam
	 TdqkuiUAkMDm6qwr/IFqLTDrw/QD3OhzhZ4V+DtO+qha0o3asgntRFrnOg5iowWhW3frD
	 A226AGOvj3ZkUz1M8WF5SRLTANkULxTNUy2T0KNIFXx7C2mLwMA6JJyNU89uiw1fPJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB03D606A69D
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB03D606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JvPEhV7C
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6aa77d4d968so1720685a12.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:14:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796109289; x=1796714089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=JvPEhV7C4yZUqUzlVf22nRrKpoHF2+QQth5DQJ3bapk4KPGu4uix28dzaozIxB4qNK
         9GXCOf24rSA9PHt4wYs2dWFUmBabKMgcb9Ep7Ivjj6Vj/KPUgbGx0v569vdoDxwugXdd
         Xsp1wxgptuUdLaFC6hxck6wu77AR/7Z9DaOZ1BkEiFeGzCMrdlYWMvbKye93bVYd+/i3
         qM1dUgvId+tceFS7oF+uNTDDCKupWqGHnPQk7vAceNrUkwdBJC8DQlAi8BDhEIprC0DZ
         utyzMY1Yl1JYwcsvuCiT15pHxDz5Cq8IMBruO5IbpUFNf9TWWal61M1+9HSpeXqydahk
         iwzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109289; x=1796714089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3r7g7w8Sppyal3VKwdW/gDHMdbA7ZPC+yIMulFe+7Y8=;
        b=VKMZO3bParg7vlf1OvqnMsk5N1+ScEpliBkfrz8dh5mg28skzmZGzJD6akPbBz6n3+
         vnmVmRd97CNCzNja1mQ74IT1sDL2crjrQ5FStMCSrhriBYyaqEv59V50bkPBumWnFRJD
         hTIsismylLxdco3xEyBpLRWLWmdrzUkKsD6dB0qkdN1XIgyzPe8oZZ97tqGrt0UZaFpz
         0+U/5gu4HptySA2ta4sAlreFUA/fmkRCPvU9l1w22Rplt91MPbg++z4Hb93MoXfZYD7l
         onklbFxiY5efX1jYpcj6iUo8noZaTZKB5QYL9LW4pQFClhe/r2C9a/xLR1PrSi5ZIfju
         dD8g==
X-Forwarded-Encrypted: i=1; AL+hErHyJGZaUeGrl+JcpQ/9/eG9EwSoIc4t+9LiGxBX1qHKQAzreKpQdfbrssxpjKQmOt2UMCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8w6ODoL2zbrr6rBMDZeOgyDmiMMtwERhpCiSxCByZwMlT2P9LQ
	ONygDeIXTVrCqv4XwIQ3aqRE/hs7mI2RdC3WoRrqOQRBHh4sdBALoMf+
X-Gm-Gg: AZFdTZcmrP7l+XgAPwTgmAcm6yYBDu7Dmeln5z9lq61zCCKjSQkH7GJ5uaq38tWxtoz
	f0WqiUGCqUUVUnwlKlBHr1wziLko0MJ8vzo4QDvz6t5Mb/zRNG8ikPfVbNhWvryEssMDE1IbE/8
	FbhIqX1S5ppxlv/B08jvQsMafannu+LugW0GxpTd8YWr3qbaDiRh0i+40kOOViSsNdZIlBv0PGd
	iGTtIjhnRy9YNNiqJYPDH8IfR+mS5136k39pEMw9+dQccyF+4hT+u8yD0IYydN91MN/Va44bEyQ
	nSDVV7c2MesA+l02DD1KBoCI0OUTL7naWoPNG354TIFswWZbat4ZKlOfOXL6DEkTmN6+uh5aGth
	pWmawqrqEhtxuQF3XHDfGb7Lf6NAiRFVsl0MaHTbbkOwU8rmaEA+2M7dfExz7EmqaYuj4UKlEQH
	9rq1ZyVN9CJ27E83VquriQDMRYTPIQEe+ZhffHeDYlhxMnBaZnByA40ZEAO/NujEu4QM4mQzv6l
	NuGlCEehW1vjLKB736EwhKTXBVSPu4QXQzgUrY5MtI+79T7lRLb4SqeknMw6nGe8BpR0iWR9oMp
	WOVtyVxriG1JGKxgLfZIolnr4UhQCnafM2gO3QJs1NXWPj74Vpm1dIuZSrJjT6j53zsD2qI=
X-Received: by 2002:a05:6402:1501:b0:6b7:c8fb:53cc with SMTP id 4fb4d7f45d1cf-6ba37c90e31mr24108232a12.1.1796109288721;
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
Received: from Nuel20.localdomain ([105.117.39.242])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm15338010a12.4.2026.11.30.23.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:14:48 -0800 (PST)
From: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
To: willemb@google.com,
	tianyi@cloudflare.com
Cc: hangbin.liu@linux.dev,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	skhan@linuxfoundation.org,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev,
	emmaonana18@gmail.com
Subject: Re: [PATCH net-next v7 0/2] selftests: net: veth: propagate check failures to exit status
Date: Tue,  1 Dec 2026 08:14:39 +0100
Message-ID: <20261201071439.7704-1-emmaonana18@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <willemb.18c9c8b6e72e4@google.com>
References: <willemb.18c9c8b6e72e4@google.com>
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

On Sun, 29 Nov 2026 09:42:56 -0500 Willem de Bruijn wrote:
> This no longer applies cleanly to current net-next due to recent
> changes in tools/testing/selftests/net/veth.sh; please rebase and
> resend while retaining the existing Reviewed-by and Tested-by tags.

Done in v8.

Thanks,
Omokefe
