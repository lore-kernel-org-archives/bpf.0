Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435789;
	b=sLkMD6mDNHoKlvEAJ/lCMeBdOU0sfcus5U+eGg8PmXJPcdc5TnPefl+CpxWCRWMcPOaW
	 cwZ/o3sxSNFkWjKi+375o2qtzYKxgX0VKUUK61/vPh5C+mcHFpprykgh9WyPnbDJSobpx
	 l323p/p0iSTHuc7hqLZXeJSGeUUKs8EnG5jAW6RXqcWofB++PvVFIDX4pxtuoRbOwSMwC
	 5Fupl/cVaI9aGRHTkZu0dFDnbTUAMxOEac8Vcnfi4KcTd2fpoWFKks4xx8UvngwywWet6
	 9lZ3jy5x+lW09vjgC+XS4EURNxuRNTgiGLvINQFSGOldcyVMIvJoZ8/POQ9uCAIoqhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
	b=kvgc3keeWODmQnqmHG0UimRx+OG6rXrAPpaGIEB62j0tpVHzKk0fUBr2aL1Dvo0l7zdm
	 /eVqg4zKb8PS6dGggzcs4VnJxe1Rx2Acv6P8tPR8heiWwjtSob9Wv08MY/tK+zJNK5p98
	 bqb+8zhZczvDD4IQSoetfJPFA7gwmkDIkzYfPjlSYqkPRSyHv2fJoWZOD5D6xEW9JJ/9B
	 zscP3y2lLm5ls0v8U1i7VRRuMoIdZbxp0do9l3odrL+YyIaW6XVe2TuvS3QJp/ufL33Z8
	 X0d0gR7y9nvERz3/Jp+Skx3MG1cxECKnIpv6IkEplB2r4vzYzo399lkKPiRca9Ov8xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FAB2606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 05:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FAB2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso3092353137.3
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 21:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435788; x=1799040588; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=WmYhASwhZf30lqW83XZqB2P+XJqkESgfCG/611ZzwBhSxbX1eYxcYha+MMwA2fbOdK
         eFPFNs8gH7NQiG7JA+HzbObGc31hmpET++qVrhGKg86ZDhzIf63aAcsjgaLiOgW6cSdi
         h4L6xA5RwedW1wU9zj6AmKwA8FRd48722JwzVOmxXQ+IgFjs3kXJ/8n2LrJAFJoGPxOc
         s7zELCnxXn2nqz7BOTpCCy3H6dc43+VL9pUz5dzcZJ4v8h6AuPgnNHUVSZs43v5QEpZq
         KvV0jm8OYTqIF4GPigaru+ePVV7boKIQnswhw2uZmVxuOknwFT2DMiBcPPTsZlNpjy06
         kooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435788; x=1799040588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=zaBE0LvsiEMv1w372zs4Wu2ohdlFoqkYTTxJOTOfWvfHtZ3qA4QdgUwPs6lLAQRJC2
         AWUBJ+FvQnFOYIZyeCA7DaoPKcWrFfrz8KTzhECStM3yIcaTuv5NRV1zbkAmumYstUXM
         ofNtVvnIG64bxEHNX6QBrrKqdxl0cqQijDN9ry8gMDFbqUt/dLUnyhwFqsSwo7MtfM9k
         KEzAu0LDcvRye/TCGEo//rAtLY8cbVL7xK0TwZZPU3LZlC47vcLFu/LQFKIuhOeeXeDe
         ZHkKsMzbjFxIRMrLgag3GyJDvIX0eKpkJ5dGxAazzciG/Ds6RPK2PbpckES2k2pZATDk
         YlMg==
X-Forwarded-Encrypted: i=1; AL+hErGHOeM4fQcH9z7+mmtHzCAQBibdXYw+HyTJzihpcF7QJY6EJWjQA2VpUA8FpwJ52UqnuV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uERvtcg5oNQxMjqgeaMAIylvXuKluaOFMdlxOJXJKYgMmY94Afg
	yLKrfCKBciMtvmbGmQgrVsC+7RmyUNimautiLaCuSex/5Af7FYSNe4Jm
X-Gm-Gg: AZFdTZdIoPSlql5QfEpTAI2Yjo+lF628HQh39m/eKLKrNtcp6v0gXMMYTCuN9miNxOC
	Z15Tz5nGuo2VzpPL39WCLKXPmKXdpEJOJPsxQPMXqVl2wTVUsNDokL3qwdi6wzFu/gsUHLMrTwO
	JfUlARpw+SNNdYn3985SErclJ8OIfbsQTesrjzEsSD8q3b7NOYVrPXD3ap2CApyvaWtNpzw+MQp
	O3cOW6RWCqqVFR8WDUSoXIkbsGB0wdLm/OuWu8KwT/Qlmbsa9y6y7y+uorVFuRzjISPfE1VGyYC
	dICgjT8yxvLgaBEM4ANAG4Zw5Zv4PdptKbWraPtZT0KdFNeMyS/GMUVkXYtvCC2eS431aSrAv6F
	1xBYOUhILXZyKZk8G8dCNzgQfQXLqktmttBulRaoFfAXut+Ndh9XtVQw6OoxvuKe1R+1NoaZwQ1
	yomepfSYj3tbkMc39QpsoaaQnNfWridgOg9aboewR5MAnXKXl0I1uS63YWLoUen6fd6wwzk8Oeu
	mQID7HBK1GCruRBplE52aNlm+GNYXqndwluKSfj1s0uJjfTyDzJNw7VcHbAFrzm2etlVQjcPsyk
	zTPgDs+TDks+cG56pVAX3R9u5fFpmcx2+R9Cn0TZzgzkoJHoWzUv+Wd+Yfpz2pzGmczltvwDIGU
	JaRoTFJHMwxr1qXaxLH8HadN4oOZSP8WZZMfitXa2V+CufGupBA3y1Zm1xqxFQgwh/uT3iW7gCg
	==
X-Received: by 2002:a05:6102:2c02:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7ddbfcad5b7mr6143278137.0.1798435788203;
        Sun, 27 Dec 2026 21:29:48 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm8609908137.1.2026.12.27.21.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:29:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 21:29:45 -0800
Message-Id: <DNW4A29NJGZU.1X208OLIFJCS1@gmail.com>
To: <luob87709@gmail.com>, "Bin Luo via B4 Relay"
 <devnull+luob87709.gmail.com@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, "Jakub Sitnicki" <jakub@cloudflare.com>,
 "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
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

On Sun, Dec 27, 2026 at 08:21 PM Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:
> unix_msg_wait_data() has several issues when waiting for data on an
> AF_UNIX socket in a sockmap:

Let's reject unix sockets in sockmap instead. See
https://lore.kernel.org/all/DJHKW8E1F6PI.P3WUIG9DZE1K@gmail.com/

pw-bot: cr
