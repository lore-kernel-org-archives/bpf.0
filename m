Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196423;
	b=LNnN6tnHyNWq73KrWW4isec0NLwJFYHfwP7MIuG3SUA+dZRHEFlxNCUHHLOWjlPga2gk
	 Rl1mu5FHCVF/l2ivr4MSkZwNBDEwcHaFKAOJ+38sqD8m6uk5e3a3t54pEj1A+qPlIxiF2
	 W1as6ODnEc7eFH9Ltl1NtnzfLXhFE6BZPntHi+q1B9n6XfND2isOIeLExhGSC8EQPj+ta
	 2JAqoop29b++GKi7bTAV59dZlvSqbmBnnZqBVd0xh7vxEmb7KyEHmxIXgBBxPkoHoJqgw
	 8xaUWsxXlrVkgqIzDQhV/A2MN04fINPACwkESuo3U7QzXcj53jJvTjgzzeaqQVekWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
	b=nPzTVTy7yqWYLO9REjwcswnTr7F2/QuPupJgwxR34hz7JKQ9nYdaIbE3MAooFXjHAogA
	 aDknQvZ24UmhJrRj8DfUAxJOyKQY5/FoTBEbWPtx9wXWQnRZRSgfPaAgdIG73IGnxjeM0
	 oYAV0JGcZJPAEm/SwEINq2xO9EK8F5tPsaE+6cZiEZuQSGcKlCTLneOEM7RTNNLCbTIuo
	 tp2Rp9amE80diY9zoGTXprvfnfsM/8ZUT65zJYCWy9rlyTAd5I0diWaSfkBChPjXGIqVM
	 tyY7rLZ9Azs54CO83h8ew9lLkVUtaud7lxu0blCS5q88XSNHFiv9AciiHZuBDqzQTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aMRbrQPO;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71DC0606A32C
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 21:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71DC0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=aMRbrQPO
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so1953105e9.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 13:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797196422; x=1797801222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
        b=aMRbrQPOkdxKA1QLh4+zYAY+ShVieRQ2vM75bLRj/pAnAmopGBGFEx3EO99v7vnmVp
         gVzySZyxDij+fI6yRRa9z6goUNno7q6egCBlp1mH7pKsStsMtheJrzLi6quLsvYfUxnH
         0xXdfaf0RJXcZz+f8ppEtRo0Hq06StryE9VDtuoe+NMRgQHUlMn6Ylc4pt9Vzn2SmR35
         OCZovZUySH/BlKKEHI0rAN5rDx/MUqdopRK9sA5Yc/3skwYAoUXVxI/u2ikLZE3ymBP4
         126kNxDtQKTNolIbFGoWWx2nCLH7PufgGcdZY96+hIC1xUklwuHyILN0J5WrNeznswjH
         aM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196422; x=1797801222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kVDTnJ/gli7ueRM3Bj4WU8rMZBj7ddW9aw59ChyyKLM=;
        b=nLyM6MiYA4cdHi60hfMgQK4/G+XpS7+ahdU0YbDNyFXA3ixF+uGdpIbKUSGVvKavSm
         tHDfLGhpfBrN98dsMhrkwbsMD2kp80IU74K0jVF7Bn+1nfs4WRAD2gaNqgkfEYNjFrCD
         Faxb9NHIug9FBvEjOomG0qQ0x1HcxxbccaobxwE5xJpZl92oh7F1isteE8RXTe2Ujw2d
         U+DcprVR3c8XzP4J7Z0vk372at6GGBUbhFHKmT6+QzWUIkN0o3E9WPpn4VIf25YvgmE4
         DHVmEBjOsZYan3OazgVfkWYp45l1xbQsuo5oHf2c1/mnRnmMwIxkPYT7z/dRyo0x3IMr
         J+rw==
X-Gm-Message-State: APuU4Z+5v+g7C5NrAuQ1+wi/BAkOFyTV+p91L/Upj9pl+aVrKwW8bXJU
	KnlghkGTlzmEKrvCIufep5U3O22+12K9ogpT1BfQE0QEFX5syWyl1/C0TgbN2WskHAfClTOj+xl
	8pVABIUg=
X-Gm-Gg: AZFdTZf/dVmerC1hPwEDvK82ZgmXZVxjSmWTEr50jzs+AGrJ7JZCxdYAESSRoZ3Eofi
	gkwuITriDiZFA9YCVmpo9zO+/wha4kjlj/IaEJsEdvA5WhDSe00+dPT5hKXhIEFYgdNRmBrUvzP
	Uoc/neJEkTg8tOJaNf90n4jr+VnKrauYMqHbvSHcHAtBUhXFY2nngUzYz9s56pzQR0S4r+7nh6H
	p7hNoKd3mU/L75mb4091g0dvZ1JRn5UpoUX2588BYKNwo8py5yR0He2PX7KPHB9SC8iE91ITTzc
	593dQb0Bo+9hvshKLyrKyaC6ilyM5+qRa+uhvc0HPGoaX1gmjOAgTZMet9louMOvqaZv7SUEhbZ
	027LQyzMvBrRWcKQuJCzoyErSVePwY9eime5Pzdu93hJzMahZn1uoRQCYNVVGDYn2Q4mqQuSHlP
	LhdXI+TW7ynMG2EP2i30f66b5PX9hhaGEwZ2xbMXVpAKDNCk48j4fjiCL9zrJnLuE6QRSVQDRJe
	V9jlI/FhmcoiiJ33Y6PceUH1+eufRxb4RDxGOdy7w9AJ1IONlfb8K2Ez4UfB3wm7z+qNDGu94FK
	f+S4QK528e0Vl1dRdw0OJb04xsKTyhJtfMxWAwigPBCmxGSYYsw=
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr85288265e9.26.1797196421919;
        Sun, 13 Dec 2026 13:13:41 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc906765b3sm80384275e9.3.2026.12.13.13.13.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:13:41 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v2 01/12] net: separate XDP program validation from installation
Date: Sun, 13 Dec 2026 23:13:23 +0200
Message-ID: <20261213211334.3483437-2-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

XDP multi attachments need to run the device checks on each member
program before the driver is asked to install anything. Let
dev_xdp_install() return after the checks when it is given no driver
callback, and move the upper device check into dev_xdp_check_upper() so
both attachment paths can use it.

No functional change.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Keep dev_xdp_install in place and let it return after the checks
   when it has no driver callback instead of splitting out
   dev_xdp_validate so the set merges with net-next without
   conflicts
---
 net/core/dev.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 161f7c14c14a..6bbcb368fd83 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -10643,6 +10643,9 @@ static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
 		return -EBUSY;
 	}
 
+	if (!bpf_op)
+		return 0;
+
 	memset(&xdp, 0, sizeof(xdp));
 	xdp.command = mode == XDP_MODE_HW ? XDP_SETUP_PROG_HW : XDP_SETUP_PROG;
 	xdp.extack = extack;
@@ -10701,14 +10704,28 @@ static void dev_xdp_uninstall(struct net_device *dev)
 	}
 }
 
+static int dev_xdp_check_upper(struct net_device *dev,
+			       struct netlink_ext_ack *extack)
+{
+	struct net_device *upper;
+	struct list_head *iter;
+
+	/* don't allow if an upper device already has a program */
+	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
+		if (dev_xdp_prog_count(upper) > 0) {
+			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
+			return -EEXIST;
+		}
+	}
+	return 0;
+}
+
 static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack,
 			  struct bpf_xdp_link *link, struct bpf_prog *new_prog,
 			  struct bpf_prog *old_prog, u32 flags)
 {
 	unsigned int num_modes = hweight32(flags & XDP_FLAGS_MODES);
 	struct bpf_prog *cur_prog;
-	struct net_device *upper;
-	struct list_head *iter;
 	enum bpf_xdp_mode mode;
 	bpf_op_t bpf_op;
 	int err;
@@ -10747,13 +10764,9 @@ static int dev_xdp_attach(struct net_device *dev, struct netlink_ext_ack *extack
 		return -EBUSY;
 	}
 
-	/* don't allow if an upper device already has a program */
-	netdev_for_each_upper_dev_rcu(dev, upper, iter) {
-		if (dev_xdp_prog_count(upper) > 0) {
-			NL_SET_ERR_MSG(extack, "Cannot attach when an upper device already has a program");
-			return -EEXIST;
-		}
-	}
+	err = dev_xdp_check_upper(dev, extack);
+	if (err)
+		return err;
 
 	cur_prog = dev_xdp_prog(dev, mode);
 	/* can't replace attached prog with link */
-- 
2.47.3

