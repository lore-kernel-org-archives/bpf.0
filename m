Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560526;
	b=WlZVEYRBteK81MHmxCBhr1KhKPJnBSGrRmN4Z9t1gyJWXx3+YqmK7tI/L/Mlt7NvBcEJ
	 RzFo0fggf0HSq5DBmEWkPLJBBif/VrXqZKW3HBh3EQ5me8XMoc6hdceXsfHiF0Jd3j06f
	 c+ev4vmADKNCd5B9E284zFJ3V+PjtY0/6MELO3hUX6RtrcsaQcgiJNy23jIleSgyQeZ7W
	 r15VEHrPjl3zblU9x1aeQxX+B4WOxjN0fYPpizpRm6ytFlCqpXG8jCZL9sk/PFPt3SfZ+
	 DbB4V4ZWkH3jfUb3xK8U11pEru/0SCSmRLQS/O3Nzz6P7uP2X1TrQvR3/DPBkJ+2LOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
	b=z6LsrH43PkUyP3KhZiNqxOEFCDbEJeWz5moN8je5rqQLzz9uE3gTh/WCI5fqYbrRaPv9
	 x8/kYggjV4YK+c23J8xkIa2z64wGjZeYG/UbyeUsLgmMZCaQ3TKW/HxJZg+smnFx++cj8
	 03GI4B0/9h6IwjJejoTpxYLkcmnho1bX5mv3Ua5vuvMIBcBwJjMQ/uT7ESmUJZ3a4HUHL
	 iZso9dMN9/i2CyJDCOUM0w/5fhcPoVREKnHM4BtqnhEQYVZihVkd1g3XwuA2UFYfdTr4u
	 JPwDjOa/h8Y2jdBJPZuh2MCnx9hSTG+pOBIrZimyjhGWl+e8XFi6wPlpImG5uqGWlDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wlSUDWu;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C199E606A682
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C199E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wlSUDWu
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bcb3cd4095so806934a91.0
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 08:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798560525; x=1799165325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=0wlSUDWuoTIsDgeRddHpS0vGL+Xym5O0zO7gKxwquTMbOUleeYIO+4XOTyQejdf+A6
         +XTktp79KeJfqNYBIw6Kjq/aEaOnsVGIjpr0humw7fNKyFBu99Gn8c1yceF7w4Vf//9h
         PhY5QrQNHjPbK2hH3tBsa15sjwVJ0ylX7JqYzIXJo7bVrWHbFWbbbcB3f63sppBPUU4P
         5h9h2qlXUqhwqK5FRRPt+8otMLIevrVdhrcNG7Zg0yzOELcVqQn/RmwF6V5LZFtY4nut
         TU3rqwjyLDmT4NVjbATxJG2c1LP2THRPbURep4uDQ8G+jZRuinefIL6DXJ0pJTOI9XJz
         biAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560525; x=1799165325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=Q8zJQ5CupaHnooRJzv18evHMpNrpyRuWwtYQUGVsVjDYnUWTb+kaSWm4bayLmMOjEX
         0MWFlFw/w947Mpw2q2lxRC6XVuIreaJGP3eBowi5vYvbXugMzu/Mi/oYog4gIpeahxOf
         7WFzg8yGH1Vy0+M2bwJaDrnKZkE7RSGjlEIpyHXHPULPSK3YlhAEIQ/eftNHMpCZeDlK
         sOa6RgSGSOE+KQ7Tc5m2WZ02bUMbyH832RHpAA41urZ4adeMScPS4/iNPjwTr9eK9983
         T2z+JV7Wp54oHr1ujoWUjDZO2YJ4EVUAok0hBKmKY4ShPi79jf+VSJDxUgfhMIjw0hLC
         Nt+g==
X-Forwarded-Encrypted: i=1; AL+hErFSAh6JvX2i7g13WnAjbX29zWhmA1M8rGfz4DMv9SiSsNQhL8Eaz8x5Y7JONyDZO6tKbic=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEFc9ioEG+o3ozwrOaMD0kJPudFkigUkzZ4W6dUIU0duwTEyUF
	4xSS3s3kByrYC9QSM9tmnCVBEPMsFsFJCmqzEk0JiUlFX/KhhxUtDav6
X-Gm-Gg: AZFdTZe1EOMJXGH2v6Sh9orOJkAA/wv6hPK6oZfI38sC1a856s39ji2Pf5eiiVYTE9x
	HMdFuyawFYLHoS3iElmWL0SCYOjUrxbEfSGRXRT50RcgckZOdcf+pLFI22AWCQxKoEpEqRXPWWs
	km4ESUrDefratBZgkZ9sNlTtsAWay0ovcej8wi+Poyw/YpGMLybMSMzmJJSJD6FgtjhJyV1tPYG
	D+NrOumZabDiYmyTnjMGpuXV7dWI+9UaUqBo2YJ6DbtiS0vDIPsdx+ma/bmR5skxijvMkSI0S9E
	U3dKH+kP8d3704CURP0cEhTml1qOuXd9D+9a+ZpdaGeH94g5fLIZcuRbDA9vZ+XxojWVor80ABW
	/+lKdcMEF1EVwnjdT+YYHrkoyOJci5rBBeEe88KJ1CAmUfYrIev3n4YlzbmUq8nZxH/USjztvv9
	MVHc6DRNvn3wAqATQZ1lBNwVnn0FUiF/Wg0s3haM9RHwZ9wsoChaSggQx6oi1fpv/zs9tkvcMqr
	I68aWqXZmX1h/OVcDrtzJSECrkpRd1oN1jy9nRaZQTOFo4DWUj31aqLC8Z2XZ0raIA9pp8Vbgb7
	t1vnypVUEUSDnp675S6McHSCmMHRCDxl0G4vXT8Jb6iVO2LARy6qrt+SDJ0RXBNNag==
X-Received: by 2002:a17:90b:35c8:b0:3bb:dd01:61cf with SMTP id 98e67ed59e1d1-3bbdd0162fdmr16201587a91.13.1798560524947;
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm2288843a91.1.2026.12.29.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Wed, 30 Dec 2026 01:08:36 +0900
Message-ID: <20261229160837.1126-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
References: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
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

Hi Nikolay,

Sorry, the changelog was wrong to credit that approach to you. You only
asked for a more central fix. Adding the header in act_mirred was my idea,
and I should have waited for an answer before sending v2.

Please drop v2. I won't send more patches for this until there is agreement
on how to fix it. The bonding v2 should wait for that too, because it relies
on this patch for the receive side.

If it helps the discussion, I can share the reproducers or test an approach.

This reply was written with the help of an AI assistant (Claude).

Thanks,
Minjun
