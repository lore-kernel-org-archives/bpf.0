Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401523;
	b=l+eSUV3bJSDlvX1FuWuQsXBVQIxXuMFyFX3XhwfmU25nBKG+08kciKUAJtCe62/Q6HdE
	 CuGCtqX0a24BPhzVvZpoRy5fC0jbW5Kz/bdckaMBKck3SLjgv9C9w2Eyp88SMybghW3Km
	 eG7uMNbDYkwLIDKrI6cEskPfFwvYhUToCJr2I2e1AYPYpvTRaTDFFKylbNftOdHe2N/KC
	 c5qSwvoLSEkgyvsvpXvlgGcxTd/E2DfTGV74TVtfW3coBr6rq/WdXYX6rBmW3A4IYpCAQ
	 XxonkAWwTZ5y9W45UE5mlVS2g2OPWXD+eSbtYGtNQGO25cNCRAnusyk0ou8Bd+TTyvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
	b=xGWA4B/pBELkav+U1sQikkgmyTHv4cXMt+Awe44Bx4Z8PypiXLulJ30s0MHhOt4bO3iQ
	 k4lA09d0iFl5E0gVxcjkNc3AYMdrLdn924CsB+Drye0KLP8b69XphNjcnE7Jdq5AT4Yid
	 9vv0NM7VMa++o3btieo8PN5O/6T0awSjUPnIlizxBGOSv4nmAgvU0q3I/zet1+1RrbYZd
	 L6KEmG1m1HJnl1BCgwebeXpeidrfjazSXzi+Wkh/qauRWIUBivJ8ru27Z9eC+ojJmmj5N
	 JP+YTmv6++A0vxp/OL9lDia26s5Cxk0qWq1PrBsxVUc47AKCn+BQTU9/iFBjRRY91JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74588606A31F
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 06:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74588606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so353387c88.1
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 22:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401522; x=1798006322; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=ATsUTErCM8s84WKaiV7vbnTc/Fb7GtIBwqxTYa9Kd7kCxkQfBvSx/a55thCR6MH7hJ
         u2PjJtjeLOvttOo/ADEybCKAr6r9Zk7zcnY1R8umZeaESHEIA28A3LEVXI16Q7ii3rZj
         L7rtJH4W7MDzglz/Mcb7RQHsDoWmphfDEDnQWwC858k+M+ROCcOL2RpIdCLP2jtaLp8z
         YWP1AEdenJMNf4jn0RyjeGJ8/rqrvTbLxkG9ml2eGObkNacm+9DOe4Oq9diDEmCG04k8
         GN+Xn8aXg6MB7tM1sCwXnoCKPEEN894NYPXtF3FQsL6tZ4Jn41ONbhfHv67cyrgoxHK0
         I8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401522; x=1798006322;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=tq5Vm69DmLBhHjniwwQRT1lb4r9673bZzmOvx9Rxc4oBBD8JgIQHw0TV4kOWmiW0SH
         j+Bo6d4eXJmhkw8tUolyzYkDaJtNTBSlHdAclUhmjczPwrq6QcotdX/moyGPFHuvMRIN
         cn9LmW7iOZYpRuubZmvqNmdOOY6W7Tw9Z/HlW5EfZ4PcdCqy4pBPm/7uKxDoMIIFFU+3
         LAYRDIhmzBem+nuo1a2yB9L9ILAcs1h67z4zncRcNn+FTWCe6kdxT6ZDMz2SD+93xBps
         GkQNJkfqNwS14/0qp1gt4GqbkJUGdeA1bMzJ7cDrSFaq4ToLUVYMSPWaoFdq8AzHPKX5
         Ww+w==
X-Forwarded-Encrypted: i=1; AL+hErFDnDkKqRtFqF7bX8Nc5dFeYPkxN4fG+S6AevOFnTCs23n2EUs05YHhy6718Nr4ENVCkLQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHqUBuZhj6DMUFEA9dfnJH1WzQVQjJeUrWbE6KbSxo7iboFaZx
	x0iMcif5gXyq3xAyNlzawVXiQFisy2YJBiX5rtRDz++DMKSrEdnR6kOr
X-Gm-Gg: AZFdTZcOe3A+QZr5ZImGpoh5Jba5iseaZmqZS6O2xWiV5zjopRgb8viqzBfE3Gspj06
	ek0bqE69HPMzJOqWWJTgbesFZbVW3NhVwfoAr6UcAxcOtQA0X+5x5lhVU2f6/dsTcOWrR9u+wJm
	AYFwYOUpdc7E0yEq5pliQ0jwXonmsI6Djz9HwAJladi52tTXludrH2pCOK08Yo9+SYeX9tisnNv
	AdBn9xsnY61BCf2sqMm9HFilAmEKCsQNydP/FclgSTEr0Wpqh3N7GE+Dc8gMrLvysFSuTgzWL3o
	pLWhOhsUZl015tiNcNPPo0ix9XTx5O2+2haBpX+GEZ+xMNPRbne78McZ/0eOEa/kmEWWOvT5Vpw
	/Z/YIMbrQn31l62Op0MxJGAE5KxJkLdcE3MRp0/F/uMBu6nbWctQ7R+VnRBkeVxuvIN4RmqWOjc
	6FNMYO2ikESa71UCfhwXU0vlv/1YL5OLXzL2Er9tcg5N0QtcVnFmRVzDyiDRwi8k8udaRfRJDDf
	Z/qlsNnminFp8xT98pAGWwpWFWczRSskiVO7lkp34673esH2z9umgXaKpGXYGUjDABkKFWDSanu
	+NgEZVubHJbqFQ1LSoNBWDvf19b4lbP6cJ9QOkETVqnEEJjWG2P5rGbnKbBzfTuagQaW5uUj0kv
	7aTYZchYoXA==
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr1535595eec.4.1797401522451;
        Tue, 15 Dec 2026 22:12:02 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30316sm10141116eec.16.2026.12.15.22.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:01 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
Subject:
 Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG destination
Date: Tue, 15 Dec 2026 22:11:42 -0800
Message-ID: <179740150271.711611.3743195024614287192@gmail.com>
In-Reply-To: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
 <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jens,

Thanks for your review and corrections. I will carefully go through an
updated version of the patches and run thorough testing and validation.
I will send v2 once it is ready.

Thanks,
Zixin
