Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625396;
	b=CKs1QTL4TQ8AA2wr/dvI7PGJf2+rKH97THJKsHRMhMi1vfcdGv8ZENtQPyiHNWevPovG
	 z2xLm8Jmzs+WckXay/B3kgpTbQKRG588t5T9igKH8Pulmb6+2+f3GpGlBzFBK7hlWRcE8
	 OMZvhMlLzKXBerv1d1oMKFXg04ZVZY6Fd1/2LdlizoVg322X20d2eF24P3onrxGteXne8
	 VDO6+KRaNzSTPShKq4vsLL7rGigWkX1Xww2RiylTOXuO8QtTZL63+N7EPumu0F8lqY6Oq
	 DiBZGDfSTxcgcqWKmtops+DLg+HIYEFVrHdtE0P3xcWVf6B1IZZfDLgynVtpFDmWxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625396;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z7ri++tQbWB9iACXPHlAsyEXzTsawAsQHqWijVQ8cok=;
	b=zCAktEHUiqjjitJGOJI5V6ZMnWIxRzZHhuUX136LCvlkTUroYrnt/p9jIfbHaDRxTL8i
	 HhL5eaYwk79r0U4tmbrKrudGyrKGh1KMl+wMaBe/JsEF4WMoZ4hlYLwuygdX1p1dal5iK
	 t6r3Gp0H0ivOql64rZUImy/BuGNpI/yurgB3AC1DPCThTpiLWXW49VVhe3ggnpyxeBVuP
	 HD2l+o7DBltEeqoekdITCVsdSbxrrGXgw3b8aGWGJ4+CL26aDb7t5D6Lpmh5vIhQI4ygI
	 4z+dalF8HpTeuuoeebs9p0dqbm8nUXnj75MJ5QuHVgb50rM7z605PX19lfpH37FawwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nq8Vy1y7;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67248606A31F
	for <vhost-user@lists.linux.dev>; Wed, 30 Dec 2026 10:09:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67248606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Nq8Vy1y7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798625394;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7ri++tQbWB9iACXPHlAsyEXzTsawAsQHqWijVQ8cok=;
	b=Nq8Vy1y7n32/b73v4qTSIpOJXlg8LEPiXGQTEjTaHzpQ6V2U2cZ6ASE7gAvO3hNi9LmMdR
	mMZzEnyCIL/LVMaWLsbbonvR+37+liekwN1VPUpWlPu4DJ//d4Q80RyzUMFs3UFBpRC2QQ
	FUjPUDAgzQOkFRf61RVPjIw5VKFfQH0=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-394-de4syCd2P_Cjety9xKyYYQ-1; Wed,
 30 Dec 2026 10:09:49 +0000
X-MC-Unique: de4syCd2P_Cjety9xKyYYQ-1
X-Mimecast-MFC-AGG-ID: de4syCd2P_Cjety9xKyYYQ_1798625388
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 33502195608A;
	Wed, 30 Dec 2026 10:09:48 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0580918004F9;
	Wed, 30 Dec 2026 10:09:46 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:56 +0400
Subject: [PATCH v9 13/25] docs/interop/vhost-user-gpu: document replies
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261230-issue-4848-v9-13-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1572;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=j+mj3XEEES8TwQJM0SQDtJA/ViZpwnLOasx94l1Cu0c=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg75/VXeVcZGoOpeCpsPB+7bBeNDpc1FakrO
 R9WhGRV4ASJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5WSGD/wIpayu9XhoQ1bLpcJ8TY7RuW4bWzueIb7FzHnyjm9/HfgVuiDNbzNr7jXxqEM60hc9s7M
 cucWUpTtKWdEg0+VuE5fwqpkIimn4hr71eZHV5OMIqbeOEGR/AWRInio/Es9w+7uvyFxB6n8O2B
 +8XW/Zb+Iw8GCSb0UgyO3fv9YSAAEJOKPG6iMOsMF/vz13qdfqhpnRhYVqhXKjqSXVQw7jtIreR
 5nZ43MvxqmvimX9/fJ3yfDqJhagOq5s/UCCDz2AnFiy7EKu58QjgejSpjozcZci3fqR7gW6E2O2
 KK/YYtaySmIKMq9I4Wjk2/PajrQWZ3fJ1+XdvXrQ7skDlzQ7rW3GjSjuDdKHverzJOblk1dCaZF
 7UgbEWwtJbEyFcvfTllIilZByGcJBrkOj6jI3GNX2cAszDmD94O2T0OnkbzSCmMDEEhepsN9jIQ
 ySM49ENU6AI0hx9fY0UeT33ywbM4t8zyx39JRq9DliuFgwgwUXJYoM2s3yX8ka5DzKHm86rTaJ+
 FxlMXXTuZt7r/hW+jkrXjZ+2pwZT9ac7YbMEQzLnYefBjJTNVKg1F5SZq6rI3eDpOX7Ymwt7ksu
 9Iou6jdeSZh9YGAcYQP7Lq9wAXqAoHkhXrgrCul3aBJYBHNB4Tx9e5z0pKZ+4RyG6doIjYICoPr
 /R8MWHhMqKa11OQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: OMRgSUOKS05GU8sE56GS8W4tVCoRULO3ayn5LjfbYW8_1798625388
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say that a request with a reply payload must
always get a reply. QEMU did not reply to GET_EDID with an invalid
scanout id, and the back-end, waiting for it, stalled its control
queue.

Require a reply to every such request, in request order, and report
errors in the reply payload, using the virtio-gpu response header type
where there is one.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 19836499044a..db9d75149b7d 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -204,6 +204,19 @@ requests sent before the stop may still arrive after it. The back-end
 must consume and discard them, so they are not taken for the replies to
 later requests.
 
+Replies
+-------
+
+The front-end must reply to every request that has a reply payload,
+even when the request is invalid, since the back-end may wait for it.
+The reply has the same request type, the reply flag set, and the reply
+payload documented for the request. Replies are sent in the order of
+the requests.
+
+Errors are reported in the reply payload when it allows it. For a
+virtio-gpu response structure, the ``type`` field of its header is set
+to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

