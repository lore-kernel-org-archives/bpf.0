Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592825;
	b=2f92EK45bMcJwlhkErFjj9mUdKbwlioEu5Kp8t3zLr1nsGQ934TleL6HhrTQUOw724fF
	 T6GHDdJWAPoP3FxGajx2Cjoqj2KwhkvzXUGzjlylYGuEsAc2J5WvMK1hLe+N83PlvAD1s
	 S+DJZMBPUFLwdCG1fci9XXayD8eVMimNqHivVFIpEcMolDB7UPxeJ7BgvcSUvCOlXVhNK
	 QWn2wjsplO9fcVpjI/OzgvoKffhVuxMurd9KcuSSdOaja3o4LG1DMMhddikSog48VLXxF
	 DaBljz7rnFR2RTOH3pc7VDI5uI5gEklRgBnx2Da3Wt17HClxjkH48ibCcbtesMjkuyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
	b=LEimu8LHILxsAtDAmgNVKZa6DwKLjYMOqNtVOet1ydhQ6a7zlqkUPq+xfxD5yeA0/Bnm
	 haS+gm9+qPVuxIsdsAx8h7f1blJmTx9LqGf+ThZxGXM1eFW9KFybwP3kpG03xQ3YiPLb9
	 nXYKgc/KcSwdKKYCu2uQGJHQT7UpaO/W0d1Q3qhynCvWlVSrJ4T5Yn96u/N8BXIqwsbW+
	 6eMx/+1WGfw9c5Hogp5Y951PSX/9TVEMU2R+yjXcHLAkaMG12KK1qbWArI4ThKVu72SJ7
	 0VkIlZmVYvF90DB383GYAe6f8+2nn6ju47io1cYOAY0VSU1xcKvmQ/ab5lspWRMNz/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7405kzK;
	arc=none smtp.remote-ip=74.125.229.134
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AFC606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66AFC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7405kzK
Received: by mail-dl2-f6.google.com with SMTP id a92af1059eb24-1afb6473195so68977c88.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 03:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592823; x=1798197623; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
        b=g7405kzKsYietK3fV4HllMDAOzxZxGmzp2jd0ZjdsbGlepQcSnXlHu5UeJ5y+UdYvN
         oKPNBt3E/ezWT2uipRY+5BOiNeEJGXJwl/2dxHjcMSoXtEl5bwDpWZVy4wNjD2NlRMpa
         L7hW+PLaynX6J79k7zC1RCqLDYQ/HjVVmBfqzEE80p56bzph76Ou91Jp+VvYQ2UvyJS5
         3pzCMscAbsEPTnTsghhQn/jQ6w9G2Vmm80xUblcXP7TK7FWcjfzT06zLSfhdcO4xhoom
         EOq1PO+ukI+d8IvGpyjg89wNZd2UZVTIGSikNQfT1fye8pDmAJSnA34xrxVCEDbcw1UI
         mD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592823; x=1798197623;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
        b=zoGPBTVcgebAKPRqkyvP3DTwh1Bhw9eqNesD9ULmfgPRBPw9YFD6rrwyfIrz3rCxh0
         qKIvuaZqyGxvqH9ZqlCbZlck6ueviKb2gCYG/0/+L6ldsDZnIFjy7pRXt1KsWRYHC1Fa
         9QlwaMWHeSsZ32Snp9RAe7pGbz0oGZ+PSKz61Y7I/4NxsAyXIehg+w7aMTUgN1EsRP7d
         poOzbsW8/ezMsN5Z+eYLuKmibHl5B6x3HRedeq11uLx82m6Iv4pU1iDUguV7gsNjS0NS
         DMX/RqSUpNhS3D2LJ8dACoTkMGrbQmjc2nI2QO+Al+8ZkDKboLQlD5XeuaFfJWv311sn
         qwng==
X-Forwarded-Encrypted: i=1; AL+hErHrbf8tjo5dSkNUFwgVroum40Q8K1kSkNdZ53hFmNxN6K3vY6L15avRSqsLXoX/3IzHswc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG0esaxJCgeVRZWw0L7a+rZSwsYLYwnB6bMd3A6t2S/ZOLfJu7
	JLSBAIGKnznbwgb7SWN/9QJNUTw0xmf0EqmzKySY0zVKlooGeX+hZqre
X-Gm-Gg: AZFdTZdc57S05X5DOnDk8QBYQm95bBIy8BNa8g9NbdKyS4n+kFh6o2XqjnmiBDyAK3y
	WJBmfo/WsnIVFEge6V+dMgbQkuGgG50sT0d3h3SCI4Grh0Zk8b+LrUJ3KVTFDY/w5CUZ1jOzHe7
	WdBzIlvNL9I+Mm4xEw/CaiHLvqLXckFBmeuUeYYyVOgaZgN4XVcutneLGDjYIPdEUPPfQmDNhGf
	5Hu9QpKhoHNoNNlQdISGY2HkslIIjDuwZYjZc9IiXJ3Z+EVhDKQwzd5oXvjXm/4vv9ekQJg46jj
	2XaGB/AePmu73la0IKU7bsO4E0J+mZ/+s+6KC/9w4NgLlmBxX5XptC+QrpbX2OKCXfeLn7vK4tF
	fFpSDbW7ztsIswyKhvV200Dy5EKWjhxs/lc90Z0n15keKPaaxKBO6CTNBIBG8KJN1Ufh85eS49w
	l3+7r7CRxcln4mLo9leXaNiuq7ZUHa/5/WQtYIAGO9k8iztBghgf8f2K4LIPEIrkO12ZsgzdmVC
	HNI+aH+u9eNFEwAEP+k0wXSs6MtP2LRHz54fOy36Zc91wL3Y6fuKSUPNE9EcXNqVyjayo0eMpQU
	g+DOkzR4l8hJp2ONJYI0LCMxTk9Obf9Ny+3QNozcv7LPwANWoDE0qVBcaEHuWPnxLnWp63v1oC6
	gyNm7S1/RcQ==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4768889c88.17.1797592823291;
        Fri, 18 Dec 2026 03:20:23 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:22 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Subject: [RFC PATCH v2 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Date: Fri, 18 Dec 2026 03:11:14 -0800
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQuCQBSE/4q8cy/Wba3oVAjRMaJbeHDXp77IN
 XZVCvG/p9a148zwzUwPnhyTh13Qg6OOPdd2FHIRgClTWxByNmqQQq5DGSrUCrnG1rEt0JPNKl+
 gZpuhkLnJVSQ2WhOM+NNRzq+5+gaXYzx558M1PkHyTX2r72SaqX3KSvZN7d7zky6cqd9o9H+0C
 1Ggyc1KS1Lp1sh9UaX8WJq6gmQYhg8n0lpR4AAAAA==
X-Change-ID: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Hi maintainers,

Thanks to Jens Axboe and Alexei Starovoitov for the review comments and
suggestions.

This is v2 of the RFC. The cBPF admission filters expose a sockaddr
context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
filters cannot see.

v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
reusing the CONNECT layout. Jens's review identified issues with that
approach:

- omitted msg_name and an explicit AF_UNSPEC sockaddr both produced an
  all-zero context, allowing an AF_UNSPEC UDP destination to bypass
  policies that allowed connected-socket sends;
- UDP/IPv4 and raw sockets can interpret the sockaddr differently from
  its family field (AF_UNSPEC or an ignored raw-bind family could hide
  the real port/address);
- SEND and SEND_ZC also accept a destination via sqe->addr2/addr_len
  and were not wired up.

v2 replaces the context layout for these opcodes with an extended
struct io_uring_bpf_sockaddr:

- family is the socket's effective address family used to parse the
  address, not merely the sockaddr family supplied by the user;
- flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT so filters can
  distinguish an explicit address from an omitted one;
- addr_len records the supplied length (clamped to 255);
- port/address fields are populated only when addr_len covers them.

The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
io_uring_bpf_ctx fields are unchanged.

Known limitation: non-INET families are family-only; AF_UNIX paths and
similar data are not exposed. This is unchanged from CONNECT.

Design points I'd still like feedback on:

1. Is this extended UAPI shape acceptable, including effective family,
   ADDR_PRESENT flag and addr_len?
2. SENDMSG with no msg_name leaves the context zeroed (ADDR_PRESENT
   clear). Is that the behavior you expect from a filter?
3. Should BIND stay in this series?
4. Longer term, is per-opcode context the right direction for opcodes
   whose arguments cannot be safely or sufficiently exposed?

The patches are RFC/POC and not intended for merge as-is. The liburing
tests have been updated and run against this version in QEMU. AI
assistance: an AI coding assistant was used to analyze the v1 RFC and
the review feedback; the changes were modified and validated manually.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (2):
      io_uring/net: add send sockaddr filter context
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h |  39 +++++++++
 io_uring/net.c                           | 131 +++++++++++++++++++++++++++++++
 io_uring/net.h                           |  12 +++
 io_uring/opdef.c                         |  10 +++
 4 files changed, 192 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe

Best regards,
--  
Zixin Wang <w1355457260@gmail.com>

