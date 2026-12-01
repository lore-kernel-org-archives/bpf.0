Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111863;
	b=5TnMGEvMqyHsGWe86vfe16h2T4kpmsz8gdtGePK3wOz5WG3e0tVh8iO0o8ubspr0DrRK
	 fgx/7sa9fN9R/+ENL3ge5VbPSQ2VyIvQx8SMVMhACUbN1PaH4FOZokB9G7bDJky5oeuZK
	 b6q08nqqXCece3pqXau5HD5G2Yhn5gBq8cJ4aHFqDh7Wgff1WA55ZLIvKUHrWpbtqKdU3
	 QIiwuUy6dRjM8svcpJOEzl+WVJs3+9G/XNem8TZlQI4xRrHDPL/PbjKGX3k8hczW5mXDW
	 GJbq2xLeEQzz4rCW1U/U9fIfZJHf2f1IQz/7WzYfAYLpn6fvSb8cLIZBYUvE/anCIiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
	b=3OlyDwm2N0Nlt6RehcPkowgq5BupWmru0kG/SzRvBREFLwE/Wy8erFmnG6oqxAai8oB1
	 RBIphmX3PdHYUjJnLnaNEXvNJ/IssTObuxF4qrKqz0lGUwY3pqfqtdZNTjMOmuZyDX1Aw
	 6r7R+ItRF4Hc4k5uTMDju880ICjIrvTDAvKfoYsCTxaLosN0gbB9BZW2rzxleGOkB+fi9
	 Hg3RPPQCQZlV27lF3NApNVKXc39AMOs2/eqftE9e38W2YrF15/NsVmVZVNb+kkziGy9F9
	 k9V8IC7tDIe1ISS+pCfHt3z3x8efMQJNl6VuwaL1W/R1HijdzSAahK5N55RIjVgEznQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlchOCfs;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987CC606A32F
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 07:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PlchOCfs
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386cf1041cdso11164568eec.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 23:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111862; x=1796716662; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
        b=PlchOCfsVdeTaIINXyWJjIiCy6IJPsh+XjeVvMnLjQO+jGRl7SpBNQ8ILwC4+ywvje
         sX4Uwn2CCaJjmr8upE4R5DcAWh4GduR6rAgFXo9FxwxyiR8F6pko+/rkw69cKzXy6B/v
         aE/fQDJ4Atp/DD/PvI8HIsvGMtmqHwOOsJLX2cFGxQ7vkilfbCxdnEAeDEp5I5AZ0q1k
         YdZs8jWTT7rLEoV1MSwt3XJ5j4wghjHoqd0IIvdKpfwVQuGHEQbd7jLSZFWyUfGsE/uD
         ynVj5aOLOJEeRGxN4YdEiJ+Q4eq5Sco7mUBU7RVgXIcFMSJwKFNqwZGiWWPJqsyRadrW
         oAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111862; x=1796716662;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=scrb1SisJ7DZbsYcJt2EZiMQkEdP95gsNAge5b4ctQA=;
        b=ojo/6r21lLnTSz03ROwnIH54pN6XgqI5PH9a8gUPefHMVm1AKMetgshNf4MQNt3dHR
         9QVEUZBiTVP+Dk9AR7kBRKsfARS/j6Y6uDk9g3g/oaGMgG5BlkntBkCl8n1W54k2H8z+
         Lztl1UFzg6qLrTcMFgvqGZvp06h5oaiVEKkykjLyO7Q4l2/b8/YoT9Ho7FMfYB2+dbfS
         BYVZ9KrQXm7LG/K98vechUmJODUfYwbSIbUEEDDoxFhjzNqFPxB8C+gRSuOCsH+IU1g0
         iS3CherhexNWjpW0RNV3DeigS+rkZxZhudiNah56wAu5w3EX3hzd3+bsTqeKbvlVs+zU
         bs4w==
X-Forwarded-Encrypted: i=1; AL+hErE9hWUoAWciEs73NeqntENuYyR0xWH+zcKyvqnzubUWXINOIWTVfmEqC8pA3RUUpQHlWKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z//tKaVOf5IbrVkKPEHodRWwDe/nAEEgygVULZBRU1bWo/1LKwo
	mt2whBFAmSbVJarharEiOie0OWBum/zDzo1cyOJDpyHrEuTaxPRSWztR
X-Gm-Gg: AZFdTZd2CUmPkyU6ReilhVO6azn6ZpljYTm+iw+bq/vFYamb/aMn3R0VVc7dqulOTl8
	SwRurxaHLe0fer3Fc8ogEN6bmdajLAbcQjLUxL+9SbwrIQcFJQ6TYXoNxI5XwnyQ1JovSGyLXbc
	U34pULdg1/S53b+yJdn2FfrDx6bPCjjFFKaYNjEobzX6Y14jtl+I70Bnclureb7QcB0RWI7GVER
	aJ3wxHyi5icSKWdjBIrJS4vc1ja/sg/oLigMiEoRRQkqLNujVAAib+VjAnT/4UmOTC9tRDeXNWK
	MqBfgaL+Vx+5ljuTCeJgSQJvHg7fQ3TRRYDODrVXUJzd2wN3cHybxKEa6T+hd2O0ELFEIq658Yu
	EncAHH4VHo/FRbACxGTT7HA+8Gl6qsnjin4euTc9UQJp2OClzy9HQqirmi4tdkqPDUb9eufRY5o
	VpteN7XAJGYV9F/5IjzjIASJfCND50BbA79sIbhzxzhvetCFZchZNhDmoIoD+31tuENfDDm+5rM
	g6N7IRcxIthCmupXp7Zda0J/YUyKwIsvP/XvRQdlLu666BlY6OTZM+qdwYivY0gmVDFigxEtxCv
	sCtsdzuKGNL7F3qPEAkD8K9iIGdkztTxclwXlvfEaFtUR88Ll5QKBBFUW7MT8GaCQOqeokyZ16c
	8VwFCELyExaAjko6v6NjnCvtK8Q1fiMUzm8UQmz2QtiaaVLcy65E4kYpMOn3uR9L2O6vRzERh
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-3856fd57eb1mr36247811eec.22.1796111861620;
        Mon, 30 Nov 2026 23:57:41 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:40 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v4 0/2] xsk: handle two header issues
Date: Tue,  1 Dec 2026 15:57:29 +0800
Message-ID: <20261201075731.36746-1-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cover more potential mac_headers cases in __dev_direct_xmit, including
xsk.

Initialize the metadata of headers in xsk.

---
V4
Link: https://lore.kernel.org/all/20261129111056.11124-1-kerneljasonxing@gmail.com/#t
1. address Sashiko's reported issue by adding strict check to prevent
   packet being writting a csum value into the wrong place.

V3
Link: https://lore.kernel.org/all/20261127105347.72997-1-kerneljasonxing@gmail.com/
1. add Bjorn's R-b tag
2. address Bjorn's and Sashiko's issues - return 0 instead of falling
back to software csum which could lead to bad exceptions like skb drop.

V2
Link: https://lore.kernel.org/all/20261124083520.45547-1-kerneljasonxing@gmail.com/
1. address issues reported by sashiko
2. introduce 0001 patch to prevent the changes from 0002 causing ICE
unintended buggy behavior because of using mac_header in ICE.


Jason Xing (2):
  net: reset the mac header in __dev_direct_xmit()
  xsk: fill in header offsets for TX checksum offload

 net/core/dev.c |  2 ++
 net/xdp/xsk.c  | 79 +++++++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 77 insertions(+), 4 deletions(-)

-- 
2.43.7

