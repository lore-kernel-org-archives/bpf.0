Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514883;
	b=RO6wiPKFXLETirYmstqWTnyQSY3FREsSExe5f/lcDMwc9+XRYWJnQXO+JXwIHy5ZnqWl
	 jIrMKgDW5enhu757rNQrnK7ILWjGN5H+q+rz2AvIednY59lMJ65wSM/yyo8ngYGfPyfK6
	 bko2LDeVAVtTnYJ698/2wgaMCMxOXh3sV+89uU4QRdJqMGzbKYGw7EazsPbMf10wmDssZ
	 teEvfjlGbEexakQJSKA7k7T+s7EuX+jsQRGRLPJQS+HDshxsEaapEMYTrNEKyU5eJyjb8
	 BNysaV0mt1MhI9hagreiA3TWZ7l35otWNT8pe/6j+c6/lal2z13WUtazdyQfEHkXTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
	b=fnOEHyVn6zGlrD6avso84oZGZY3DFAD+oPjMycBHa75P5Pz7OvHYqzFD/N7kEkLhVubp
	 qrTIfyKNeq003UF1CDQprY++AZRBeQAXpz8mXKjGSVP5hEAzyQ/2yxRonrJcgdvHgNm+W
	 aerJVFnwhjWPzHokwPuvn3AN5kzv3j826oWyAR14AiZE316YeGkjiUuAetZO5EPIVZa10
	 SAL+/+SBH2ZEzzJB+VtzQIl6Y0JKCmfzz96unr/zDWDBekK1VonHUhrI181V3WP5frduQ
	 QKXClZhOp6JJG/EvZJGXvx5YVb2P6UiGBG5skRQaLpHAF3E/OSyd64wLc/tkgYWgmJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FxxzsAlO;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4962860A2615
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 13:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4962860A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=FxxzsAlO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so6268365e9.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 05:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514882; x=1798119682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
        b=FxxzsAlOQXsBEepRX11mPOyXkM1ZEDSkfUZCmBw89V/Z5qKjZeRA+h8aNPKZjXHORn
         5C7AnMoodr00wo4civ2L4/peAvXt8p/ErdK+/ZvHc19A+F15juybMjwyRpKXmfeQkAHE
         0XDxPacpczoDgkfhRScRGe6Yv4CdWdiYbVfxNnsvuVM1U1lbaSLsZpCClcIDofnMrXII
         a8CPTB/qD53YJakTQE4LrqxBT+OcmLdpaEGS2u8uYcHyJAkFHtM0A4OduzXVafLc7L1V
         e7J38i3G7bjKIXQoAqdUgSTxNCSseDllzp5flCbq6JOrQDFc/Op/LIQ2p2NWJdqHO6oJ
         GWpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514882; x=1798119682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
        b=kqrI9fLcnDen2IqEO4bxLKmcnirpJrpOgDsgXxwXYzceT8rz2hKpOsWIkjdgRLEYGV
         sF5jXd6bDS4GYymAasxHzBf4cU5wDqhVK1sKQvzr3G8uKVFauB1C2bIMrSaQMANhILiK
         rQrKkSnY+QJ2zgDacTlisxRGxlPMA2YcZycdPosC9C7xNGoNRFIUzYRRKl0rgQ1Exemq
         pTZfai0SfTYK47wqOEtpkUEeTjTRkWe5itW5JOmrajFrKkRsY8wiWgx2VYy2bNxbtAZA
         4dCf5XptD/CzjU6NMctrtKvG4yOPNYNjEiFGJeG+GtSH8A0UoM+hGpsoQ049sQpuvWwD
         V4nw==
X-Gm-Message-State: AB4q+uEfMGLmPBPvnYEjHFGTLWQZMwUI4wHCRjpZ9g8WQC8YPmDX/lmJ
	IHuKpB/Q/kduIXOqcJYr87+4NsN7CELrFzSMqZhADXi66R/YfQZH2psIPWhjZW3/9Lbgyco9oZL
	hiJJy
X-Gm-Gg: AZFdTZdxOs0ey+dWDdv366tA8FwxFm4YQErfUvDowLbY9MAlAHHBGKwIuFPqPwfa9KI
	ORk6oMj/ry/RxUvGboGidu1V30Wpd8YWaeYtFdabYJKKmMonBn4IKxujxpj1NHyUyxBc69WGdvl
	WtkvrOhgdwz3X3N/kR/RzDxK9+RfrjNirwmE46Qstux5gCSI0V2Mm9lDh6A1NOYETgNlFAqtRb7
	lomULJGGffEpJ1qYkzWgVAEUpQEq7rmkPXeD7InJldB/O6otKxLyVHuxlGlnBhN3xQik4ia9DAE
	vDK+6L7FbXxY3IOH9q54yx4MiN1OLnMw1iGHBJUrL1xXy0ErYwkGElWmQoHUQXMoYVYOjYK7u8f
	unvzUING5JZdDM3R401PFJmlVapRzqFFYmxn+m8eNykH00SasMAKdIojx2rzQHEb0UD4CUG0lV+
	4P/fNwOLPCgsqEMo1lEe26SucrjExPn3XnR6fG5i4BhKLb+m+NFTwnEUgovoAYsnzu9pbUZWZ0V
	f0HzcEnk62Q8Qe+yzXfcTbg5WXnwvsBeE7gTQgBNPn6P0rI/JBEHlj9j92zOa5ijWjvYCMxO4P3
	UUP6Bk7olygBC3XBMVt9l5ibY1R5cSKQJ+1Tb4yTJtvbghVYh7O0l7032FMkQoA/XnGL7BjY
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr39282245e9.15.1797514881483;
        Thu, 17 Dec 2026 05:41:21 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8bfe1070sm254817725e9.15.2026.12.17.05.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:20 -0800 (PST)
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
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 12/12] Documentation: bpf: describe XDP multi attachment
Date: Thu, 17 Dec 2026 15:41:02 +0200
Message-ID: <20261217134102.1002987-13-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Document the attachment, ordering, verdict and query semantics of
BPF_XDP_INGRESS links, including how they interact with the legacy XDP
program.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v3:
 - Document that the mode is required, that the legacy program cannot
   be a placement reference and does not change the revision, and that
   the chain stays when the legacy program cannot be reinstalled
 - Fix the execution order (chain order, not attach order), the
   fragment rule with a legacy program attached, and the generic mode
   reporting of the chain program and of invalid actions
v2:
 - The revision and the fragment support of a native chain reset when
   the chain is removed with the last multi link (sashiko)
 - Describe the query of multi links only, XDP_NEXT as the
   bpf_redirect_map() lookup failure action, and drop the CAP_NET_ADMIN
   requirement (Alexei)
---
 Documentation/bpf/index.rst     |   1 +
 Documentation/bpf/xdp-multi.rst | 112 ++++++++++++++++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 Documentation/bpf/xdp-multi.rst

diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..8a4bb28ecffa 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -34,6 +34,7 @@ that goes into great technical depth about the BPF Architecture.
    linux-notes
    other
    redirect
+   xdp-multi
 
 .. Links:
 .. _BPF and XDP Reference Guide: https://docs.cilium.io/en/latest/bpf/
diff --git a/Documentation/bpf/xdp-multi.rst b/Documentation/bpf/xdp-multi.rst
new file mode 100644
index 000000000000..7ffcdc5ecfa0
--- /dev/null
+++ b/Documentation/bpf/xdp-multi.rst
@@ -0,0 +1,112 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+XDP multi attachment
+====================
+
+The ``BPF_XDP_INGRESS`` attach type lets several applications attach XDP
+programs to the receive path of one network device. Each attachment is a
+``BPF_LINK_TYPE_XDP`` multi link. The existing netlink and ``BPF_XDP`` link
+interfaces keep managing a single legacy program on the same device and mode.
+Their ``XDP_FLAGS_UPDATE_IF_NOEXIST`` and ``XDP_FLAGS_REPLACE`` flags only
+apply to the legacy program, and removing the legacy program leaves the multi
+links attached.
+
+Attaching
+=========
+
+Use ``BPF_LINK_CREATE`` with ``BPF_XDP_INGRESS`` and the device's ifindex.
+``link_create.xdp.mode`` is required: set it to ``XDP_FLAGS_SKB_MODE`` for
+generic XDP or ``XDP_FLAGS_DRV_MODE`` for native XDP. Any other value,
+including zero, is rejected with ``EINVAL``. Native mode requires a driver with
+XDP support. Stacked devices propagate the attachment to their lower devices in
+the same way as a legacy native program.
+
+A link is appended by default. ``BPF_F_BEFORE`` and ``BPF_F_AFTER`` place it
+relative to another multi link, given by the link or its program through
+``relative_fd`` or, with ``BPF_F_ID``, ``relative_id``. Set ``BPF_F_LINK`` if
+the reference names a link. The legacy program cannot be a reference.
+``expected_revision`` rejects the request with ``ESTALE`` if the attachments
+changed since the revision was queried. Zero skips the check.
+
+``BPF_LINK_UPDATE`` replaces a link's program in place. A link is released
+with ``BPF_LINK_DETACH`` or when its last reference is dropped. A chain holds
+up to 63 links.
+
+Removing the last multi link removes the chain and reinstalls the legacy
+program, if one is attached, in its place. If the reinstall fails, the
+chain stays and runs only the legacy program.
+
+Execution order
+===============
+
+Multi links run in chain order, as reported by the query, followed by the
+legacy program if one is attached. A program returns ``XDP_NEXT`` to continue
+with the next program. ``XDP_NEXT`` from the last multi link, with no legacy
+program, results in ``XDP_PASS``. Any other verdict ends the chain. Each
+program sees the packet geometry changes made by the programs before it.
+``XDP_NEXT`` is also accepted as the lookup failure action of
+``bpf_redirect_map()``, so a program can redirect to an ``AF_XDP`` socket or
+device when the map has an entry and let the chain continue otherwise.
+
+The legacy program keeps its original verdict semantics: whatever it returns
+is the final verdict, including a return value of ``XDP_NEXT``, which is
+treated as an invalid action.
+
+Native members and the legacy program must agree on fragment support.
+Without a chain, the first multi link must match the legacy program, if one
+is attached. A native chain keeps the fragment support of its first multi link
+for as long as it exists. Generic mode chains require linear packets, so they
+cannot be attached while TCP header-data split is enabled on the device, and
+header-data split cannot be enabled while one is attached.
+
+Unregistering the device detaches all multi links. Open or pinned links can
+still be inspected afterwards, but no longer report a device or mode.
+
+While a chain is installed, the driver, or the stack in generic mode, runs an
+internal chain program. Invalid-action warnings and XDP tracepoints report that
+program, which has no ID or name, rather than the program that returned the
+verdict. Attach ``fexit`` to a member program to see its verdicts.
+
+Query
+=====
+
+``BPF_PROG_QUERY`` with ``BPF_XDP_INGRESS`` reports the multi links of a
+device in execution order, in the same format as tcx. Native and generic XDP
+cannot be active on a device at the same time, so the query reports the mode
+that has multi links. The legacy program is reported by rtnetlink as before.
+
+``revision`` changes when multi links are attached, detached or updated,
+not when the legacy program changes while multi links are attached. It is
+one while the device has no chain and restarts at one when the chain is
+removed.
+
+rtnetlink reports a mode as attached while it has multi links. The program
+ID attributes are only present for a legacy program, so a device with only
+multi links reports an attached mode without a program ID.
+
+``bpf_link_info.xdp.attach_type`` is ``BPF_XDP_INGRESS`` for a multi link and
+``BPF_XDP`` for a legacy link. ``bpf_link_info.xdp.mode`` is
+``XDP_FLAGS_SKB_MODE``, ``XDP_FLAGS_DRV_MODE`` or ``XDP_FLAGS_HW_MODE``, and
+zero once the link has no device. The link's fdinfo shows the same values.
+
+libbpf
+======
+
+``bpf_program__attach_xdp_multi()`` creates a multi link. ``mode`` is required
+and selects ``XDP_FLAGS_SKB_MODE`` or ``XDP_FLAGS_DRV_MODE``; NULL opts or a
+zero mode fail with ``EINVAL``.
+
+.. code-block:: c
+
+    #include <bpf/libbpf.h>
+    #include <linux/if_link.h>
+
+    struct bpf_link *attach_first(struct bpf_program *prog, int ifindex)
+    {
+	    LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
+			.flags = BPF_F_BEFORE,
+			.mode = XDP_FLAGS_DRV_MODE);
+
+	    return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
+    }
-- 
2.47.3

